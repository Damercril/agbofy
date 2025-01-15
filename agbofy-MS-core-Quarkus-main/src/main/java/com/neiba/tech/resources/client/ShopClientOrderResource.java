package com.neiba.tech.resources.client;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.client.IShopClientOrderFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.PositionGPS;
import com.neiba.tech.data.enums.LANGUAGE;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.models.*;
import com.neiba.tech.data.request.client.ArticleCartRequest;
import com.neiba.tech.data.request.client.NewOrderRequest;
import com.neiba.tech.services.*;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claim;
import org.eclipse.microprofile.jwt.Claims;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import java.util.*;
import java.util.stream.Collectors;


@Default
@Path("mobile/client/shop-order")
@RequestScoped
@Tag(name = "Client shop order", description = "Ends points pour la gestion des commandes des boutiques")
public class ShopClientOrderResource implements IShopClientOrderFeature {
    @Inject
    ShopService shopService;
    @Inject
    AddressService addressService;

    @Inject
    ArticleService articleService;

    @Inject
    ArticleCartService articleCartService;
    @Inject
    OrderService orderService;

    @Inject
    NotificationService notificationService;
    @Inject
    ClientService clientService;

    @Inject
    Validator validator;
    @Inject
    @Claim("shopId")
    String shopId;

    @Inject
    @Claim(standard = Claims.kid)
    String clientId;

    @Override
    @RolesAllowed({"Client"})
    public Response findAll(Integer limit, Integer page, String startDate, String endDate, String orderBy, String orderType) {

        ApiResponse<Object> response = new ApiResponse<>();
        try {
            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);

            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;

            Pagination<Order> orders = orderService.filterForClient(clientId, shopId, limit, page, startDate, endDate, orderBy, orderType);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(orders);
            response.setStatusMessage("Liste des commandes");

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_SHOP_NOT_AVAILABLE);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'exportation des données.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Public-shop", "Client"})
    public Response newOrder(NewOrderRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);


            Map<String, Set> violations = new ValidatorFactory<NewOrderRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            Client client = null;
            List<Address> addresses = null;
            if (clientId != null) {
                client = clientService.getEntity(clientId);
                addresses = client.getAddresses();

            } else {
                // find by phone
                List<Client> clients = clientService.getAllWithFilterColumn("phone", body.address.phone);
                if (!clients.isEmpty()) {
                    client = clients.get(0);
                } else {
                    client = new Client();
                    client.setFirstName(body.address.firstName);
                    client.setLastName(body.address.lastName);
                    client.setPhone(body.address.phone);
                    if (body.createAccount != null && body.createAccount) {
                        client.setAnonymous(false);
                    } else {
                        client.setAnonymous(true);
                    }

                    client.setId(clientService.createOne(client));// = ;
                }
            }
            addresses = addresses == null ? new ArrayList<>() : addresses;
            Address address = new Address();
            address.setCityName(new LocalizedString(LANGUAGE.FR, body.address.city));
            address.setAddress(new LocalizedString(LANGUAGE.FR, body.address.address));
            address.setTelephone(Collections.singletonList(body.address.phone));
            address.setId(addressService.createOne(address));
            addresses.add(address);
            client.setAddressIds(addresses.stream().map(Address::getId).collect(Collectors.toList()));
            clientService.updateEntity(client);

            // check if the article is available in the shop

            Order order = new Order();
            order.setClientId(client.getId());
            order.setShopId(shopId);
            order.setTelephone(body.address.phone);
            order.setPaymentMethode(body.paymentMethode);
            order.setCouponCode(body.couponCode);
            order.setStatus(ORDER_STATUS.CREATED);
            //order.setCoupon(body.couponCode);
            order.setAddress(new LocalizedString(LANGUAGE.FR, body.address.address));
            order.setCityName(new LocalizedString(LANGUAGE.FR, body.address.city));
            if (body.address.firstName != null && body.address.lastName != null)
                order.setName(new LocalizedString(LANGUAGE.FR, body.address.firstName + " " + body.address.lastName));

            PositionGPS positionGPS = new PositionGPS();
            positionGPS.setLat(body.address.lat);
            positionGPS.setLng(body.address.lon);
            order.setPosition(positionGPS);

            String kuuid = UUID.randomUUID().toString();
            order.setKindUUID(kuuid);

            List<ArticleCart> articleCarts = new ArrayList<>();
            for (ArticleCartRequest cartItem : body.articles) {
                Article article = articleService.getEntity(cartItem.articleId);

                ArticleCart articleCart = new ArticleCart();
                articleCart.setArticleId(article.getId());
                articleCart.setQuantity(cartItem.quantity);
                articleCart.setArticleName(article.getName());
                articleCart.setArticleImage(article.getImages());
                articleCart.setPrice(article.getPrice());
                articleCart.setTotalPrice(article.getPrice() * cartItem.quantity);
                articleCart.setId(articleCartService.createOne(articleCart));
                articleCarts.add(articleCart);
            }
            order.setArticleCartIds(articleCarts.stream().map(ArticleCart::getId).collect(Collectors.toList()));
            order.setId(orderService.createOne(order));

            notificationService.notifyNewOrder(order, client, shop);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(orderService.getEntity(order.getId()));
            response.setStatusMessage("Votre commande a été enregistrée avec succès");
        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_SHOP_NOT_AVAILABLE);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la création du panier");
        }
        return Response.status(200).entity(response).build();
    }
}

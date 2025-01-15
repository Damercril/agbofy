package com.neiba.tech.resources.client;

import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.client.IShopArticleFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.models.Article;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.services.AddressService;
import com.neiba.tech.services.ArticleService;
import com.neiba.tech.services.ShopService;
import com.neiba.tech.services.UserService;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claim;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import jakarta.annotation.security.RolesAllowed;
import java.util.List;


@Default
@Path("mobile/client/shop-article")
@RequestScoped
@Tag(name = "Client shop article", description = "Ends points pour la gestion des articles des boutiques")
public class ShopArticleResource implements IShopArticleFeature {

    @Inject
    ShopService shopService;
    @Inject
    AddressService addressService;

    @Inject
    ArticleService articleService;

    @Inject
    UserService userService;

    @Inject
    Validator validator;
    @Inject
    @Claim("shopId")
    String shopId;

    @Override
    @RolesAllowed({"Public-shop", "Client"})
    public Response findAll(Integer limit, Integer page, Integer minAmount, Integer maxAmount, String categoryId, String filter, String orderBy, String orderType) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;

            Pagination<Article> articles =  articleService.getAllForClient(shopId, limit, page, minAmount, maxAmount, categoryId, filter, orderBy, orderType);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(articles);
            response.setStatusMessage("Liste des articles de la boutique " + shop.getName());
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
    @RolesAllowed({"Client"})
    public Response myFavorites() {
        ApiResponse<Object> response = new ApiResponse<>();
        try {

            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);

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
}

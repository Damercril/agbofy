package com.neiba.tech.resources.client;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.client.IClientDeliveryAddressFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.data.request.client.ClientAddressRequest;
import com.neiba.tech.services.AddressService;
import com.neiba.tech.services.ShopService;
import com.neiba.tech.services.UserService;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claim;
import org.eclipse.microprofile.jwt.Claims;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import jakarta.annotation.security.RolesAllowed;
import java.util.Map;
import java.util.Set;



@Default
@Path("mobile/client/delivery-address")
@RequestScoped
@Tag(name = "Client delivery address",
        description = "Ends points pour la gestion des adresses de livraison des clients")
public class ClientDeliveryAddressResource implements IClientDeliveryAddressFeature {

    @Inject
    ShopService shopService;
    @Inject
    AddressService addressService;

    @Inject
    UserService userService;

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
    public Response addDeliveryAddress(ClientAddressRequest body) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {

            Map<String, Set> violations = new ValidatorFactory<ClientAddressRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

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

    @Override
    @RolesAllowed({"Client"})
    public Response deliveryAddresses() {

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

    @Override
    @RolesAllowed({"Client"})
    public Response updateDeliveryAddress(String addressId, ClientAddressRequest body) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {


            Map<String, Set> violations = new ValidatorFactory<ClientAddressRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }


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

    @Override
    @RolesAllowed({"Client"})
    public Response deleteDeliveryAddress(String addressId) {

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

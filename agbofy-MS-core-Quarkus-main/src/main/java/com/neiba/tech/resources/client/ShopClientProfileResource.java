package com.neiba.tech.resources.client;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.client.IShopClientProfileFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.models.Client;
import com.neiba.tech.data.models.Notification;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.data.request.IllustrationRequest;
import com.neiba.tech.data.request.client.ClientProfileRequest;
import com.neiba.tech.data.request.client.DefinePasswordRequest;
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

import java.util.List;
import java.util.Map;
import java.util.Set;


@Default
@Path("mobile/client/profile")
@RequestScoped
@Tag(name = "Client profile",
        description = "Ends points pour la gestion du profil client")
public class ShopClientProfileResource implements IShopClientProfileFeature {

    @Inject
    ShopService shopService;
    @Inject
    CloudFileService cloudFileService;

    @Inject
    ClientService clientService;

    @Inject
    Validator validator;


    @Inject
    AddressService addressService;

    @Inject
    NotificationService notificationService;

    @Inject
    @Claim("shopId")
    String shopId;

    @Inject
    @Claim(standard = Claims.kid)
    String clientId;


    @Override
    public Response getNotifications(Integer limit, Integer page, String filter, String orderBy, String orderType) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;
            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);

            Pagination<Object> notificationList = notificationService.getAllWithFilterColumn("receiverId", clientId, shopId, limit, page, orderBy, orderType);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(notificationList);
            response.setStatusMessage("Profil de la boutique " + shop.getName());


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
    public Response getProfile() {

        ApiResponse<Object> response = new ApiResponse<>();

        try {

            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);

            Client client = clientService.getEntity(clientId);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(client);
            response.setStatusMessage("Profil de la boutique " + shop.getName());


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
    public Response updateProfile(ClientProfileRequest body) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {

            Map<String, Set> violations = new ValidatorFactory<ClientProfileRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }
            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);


            Client client = clientService.getEntity(clientId);
            client.setFirstName(body.firstName);
            client.setLastName(body.lastName);

            if (body.email != null && !body.email.isEmpty()) {
                List<Client> clients = clientService.getAllWithFilterColumn("email", body.email);
                if (!clients.isEmpty()) {
                    Client client1 = clients.get(0);
                    if (!client1.getId().equals(client.getId())) {
                        response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                        response.setData("Un compte avec cet email existe déjà.");
                        response.setStatusMessage("Un compte avec cet email existe déjà.");
                        return Response.status(200).entity(response).build();
                    }
                }
            }

            client.setEmail(body.email);

            clientService.updateEntity(client);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(client);
            response.setStatusMessage("Profil du client mis à jour avec succès.");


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
    public Response definePassword(DefinePasswordRequest body) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {


            Map<String, Set> violations = new ValidatorFactory<DefinePasswordRequest>(validator).validateModel(body);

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
    public Response uploadIllustrator(IllustrationRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            if (clientService.getTableDescriptor().singleMediaField().equals("")) {
                response.setStatusCode(452);
                response.setData(Map.of(
                        "id", clientId
                ));
                response.setStatusMessage("Opération non supportée");
                return Response.status(200).entity(response).build();
            }

            Client entry = clientService.getEntity(clientId);


            if (entry == null) {
                response.setStatusCode(422);
                response.setData(Map.of(
                        "id", clientId
                ));
                response.setStatusMessage("Données invalides");
                return Response.status(200).entity(response).build();
            }

            if (clientService.getTableDescriptor().singleMediaField() == null || clientService.getTableDescriptor().singleMediaField().isEmpty()) {
                response.setStatusCode(425);
                response.setData(Map.of(
                        "id", clientId
                ));
                response.setStatusMessage("Opération non supporté");
                return Response.status(200).entity(response).build();
            }


            String cloudFile = cloudFileService.extractImage(body.image, clientService.getTableName());

            entry.setAvatar(cloudFile);
            clientService.updateEntity(entry);

            response.setStatusCode(200);
            response.setStatusMessage("Votre avatar a été mis à jour avec succès.");
            response.setData(entry);
        } catch (Exception exception) {
            //Sentry.captureException(exception);
            exception.printStackTrace();
            response.setStatusCode(500);
            response.setStatusMessage(exception.getLocalizedMessage());
        }
        return Response.status(200).entity(response).build();


    }

}

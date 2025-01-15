package com.neiba.tech.resources.shop;


import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.commons.Utilities;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.config.FOLDERS;
import com.neiba.tech.core.consts.OFFER;
import com.neiba.tech.core.features.customer.ICustomerFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.*;
import com.neiba.tech.data.request.TokenRequestBody;
import com.neiba.tech.data.request.customer.CustomerPasswordDefineRequest;
import com.neiba.tech.data.request.customer.CustomerProfileFormRequest;
import com.neiba.tech.services.*;
import io.smallrye.jwt.build.Jwt;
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

import java.time.Instant;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Default
@Path("shop/manage")
@RequestScoped
@Tag(name = "Customer profile Management", description = "Gestion du profile du marchand ( creation, et creation de boutique , gestion des abus, gestion des notes et commentaires, gestion des articles, gestion des stocks, gestion des abonnements, gestion des commandes, gestion des livraisons, gestion des paiements, gestion des factures, gestion des coupons, gestion des promotions, gestion des abonnements)")
public class CustomerProfileResources implements ICustomerFeature {
    @Inject
    ShopService shopService;
    @Inject
    CloudFileService cloudFileService;

    @Inject
    UserService userService;
    @Inject
    SubscriptionService subscriptionService;
    @Inject
    PaymentService paymentService;
    @Inject
    OfferService offerService;
    @Inject
    DeviceService deviceService;
    @Inject
    AppConfig appConfig;
    @Inject
    NotificationService notificationService;

    @Inject
    Validator validator;
    @Inject
    @Claim(standard = Claims.kid)
    String customerId;
    @Inject
    @Claim("shopId")
    String shopId;

    @Override
    @RolesAllowed({"Customer"})
    public Response getProfile() {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);
            List<Shop> shops = shopService.getAllWithFilterColumn("customerId", customerId);

            response.setData(Map.of(
                    "user", user,
                    "shops", shops
            ));
            response.setStatusCode(HttpContextStatus.MOBILE_SUCCESS_OPERATION);
            response.setStatusMessage("Profil récupéré avec succès.");

        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération du profil.");
        }
        return Response.status(200).entity(response).build();

    }

    @Override
    @RolesAllowed({"Customer"})
    public Response deleteAccount() {
        ApiResponse<Object> response = new ApiResponse<>();

        try {


        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la demande de suppression de compte.");
        }
        return Response.status(200).entity(response).build();
    }


    @Override
    @RolesAllowed({"Customer"})
    public Response defineNewPassword(CustomerPasswordDefineRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            User user = userService.getEntity(customerId);

            if (!user.getPassword().equals(user.getPassword())) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Le mot de passe actuel est incorrect.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            user.setLastPassword(user.getPassword());
            user.setLastPasswordDate(OffsetDateTime.now());
            user.setPassword(body.password);
            userService.updateEntity(user);

            response.setData(user);
            response.setStatusCode(HttpContextStatus.MOBILE_SUCCESS_OPERATION);
            response.setStatusMessage("Mot de passe mis à jour avec succès.");

        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors du changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response editProfile(CustomerProfileFormRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            User user = userService.getEntity(customerId);

            if (body.name != null && !body.name.isEmpty()) {
                user.setFirstName(body.name);
            }

            if (body.lastName != null && body.lastName.isEmpty()) {
                user.setLastName(body.lastName);
            }

            if (body.firstName != null && !body.firstName.isEmpty()) {
                user.setFirstName(body.firstName);
            }

            if (body.gender != null) {
                user.setGender(body.gender);
            }

            if (body.email != null && !body.email.isEmpty()) {

                List<User> _users = userService.getAllWithFilterColumn("email", body.email);

                if (!_users.isEmpty() && !_users.get(0).getId().equals(customerId)) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Cette adresse email est déjà utilisée");
                    response.setStatusMessage("ERROR_DATA_NOT_VALID");
                    return Response.status(200).entity(response).build();
                }

                user.setEmail(body.email);
            }
            if (body.phone != null && !body.phone.isEmpty()) {

                List<User> _users = userService.getAllWithFilterColumn("phone", body.phone);

                if (!_users.isEmpty() && !_users.get(0).getId().equals(customerId)) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Le numéro de téléphone est déjà utilisé");
                    response.setStatusMessage("ERROR_DATA_NOT_VALID");
                    return Response.status(200).entity(response).build();
                }

                user.setPhone(body.phone);
            }

            if (body.avatar != null) {
                user.setAvatar(cloudFileService.extractImage(body.avatar, FOLDERS.CUSTOMER));
            }


            userService.updateEntity(user);

            response.setData(user);
            response.setStatusCode(HttpContextStatus.MOBILE_SUCCESS_OPERATION);
            response.setStatusMessage("Profil mis à jour avec succès.");


        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la mise à jour du profil.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response updateTokenFirebase(TokenRequestBody body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Device device = new Device();
            List<Device> devices = deviceService.getAllWithFilterColumn("userId", customerId);

            if (!devices.isEmpty()) {
                device = devices.get(0);
            } else {
                device.setUserId(customerId);
                deviceService.createOne(device);
            }

            device.setTokenFCM(body.token);
            deviceService.updateEntity(device);

            response.setData(user);
            response.setStatusCode(HttpContextStatus.MOBILE_SUCCESS_OPERATION);
            response.setStatusMessage("Token mis à jour avec succès.");

        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération du profil.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response getShops() {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            List<Shop> shops = shopService.getAllWithFilterColumn("customerId", customerId);

            response.setData(shops);
            response.setStatusCode(HttpContextStatus.MOBILE_SUCCESS_OPERATION);
            response.setStatusMessage("MOBILE_SUCCESS_OPERATION");

        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération des boutiques.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response selectShop(String shopId) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);


            Shop shop = shopService.getEntity(shopId);


            if (shop == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cette boutique n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            if (!shop.getCustomerId().equals(customerId)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cette boutique ne vous appartient pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            if (shop.getLocalDomain() == null) {
                String domain = shopService.generateLocalDomainName(shop.getName().getDefault());
                shop.setLocalDomain(domain);
                shopService.updateEntity(shop);
            }

            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("Customer")
                    .claim(Claims.kid, user.getId())
                    .claim("shopId", shop.getId())
                    .expiresAt(expired).sign();

            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            return Response.status(200).entity(response).build();

        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors du changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();

    }


    @Override
    @RolesAllowed({"Customer"})
    public Response logOutShop() {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            // validation
            Shop shop = shopService.getEntity(shopId);
            if (shop == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cette boutique n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            User user = userService.getEntity(customerId);

            if (user == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cet utilisateur n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            if (!shop.getCustomerId().equals(customerId)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cette boutique ne vous appartient pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            // send token
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("Customer")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // Notification service : send OTP
            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            return Response.status(200).entity(response).build();

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la demande de changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }
}

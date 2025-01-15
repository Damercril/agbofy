package com.neiba.tech.resources.deliveryman;

import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.config.FOLDERS;
import com.neiba.tech.core.features.deliveryman.IManProfileFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.DeliveryMan;
import com.neiba.tech.data.models.Device;
import com.neiba.tech.data.request.TokenRequestBody;
import com.neiba.tech.data.request.customer.CustomerPasswordDefineRequest;
import com.neiba.tech.data.request.deliveryman.ManProfileFormRequest;
import com.neiba.tech.services.CloudFileService;
import com.neiba.tech.services.DeliveryManService;
import com.neiba.tech.services.DeviceService;
import com.neiba.tech.services.NotificationService;
import com.neiba.tech.services.notifications.EmailNotificationService;
import com.neiba.tech.services.notifications.SMSNotificationService;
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


@Default
@Path("delivery-man/profile")
@RequestScoped
@Tag(name = "Delivery man profile ", description = "Api pour les ressources liées au profil du livreur")
public class ProfileResources implements IManProfileFeature {


    @Inject
    Validator validator;
    @Inject
    DeliveryManService userService;
    @Inject
    CloudFileService cloudFileService;
    @Inject
    DeviceService deviceService;
    @Inject
    NotificationService notificationService;

    @Inject
    AppConfig appConfig;
    @Inject
    SMSNotificationService smsNotificationService;
    @Inject
    EmailNotificationService emailNotificationService;

    @Inject
    @Claim(standard = Claims.kid)
    String deliveryManId;

    @Override
    @RolesAllowed({"DeliveryMan"})
    public Response getProfile() {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            response.setData(userService.getEntity(deliveryManId));
            response.setStatusCode(200);
            response.setStatusMessage("success");
        } catch (Exception e) {
            response.setStatusCode(500);
            response.setStatusMessage("error");
            response.setData(e.getMessage());
        }
        return Response.status(200).entity(response).build();
    }

    @Override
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
    @RolesAllowed({"DeliveryMan"})
    public Response defineNewPassword(CustomerPasswordDefineRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            DeliveryMan user = userService.getEntity(deliveryManId);

            if (!user.getPassword().equals(user.getPassword())) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Le mot de passe actuel est incorrect.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            user.setPassword(user.getPassword());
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
    @RolesAllowed({"DeliveryMan"})
    public Response editProfile(ManProfileFormRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            DeliveryMan user = userService.getEntity(deliveryManId);

            if (body.name != null && !body.name.isEmpty()) {
                user.setFirstName(body.name);
            }

            if (body.lastName != null && !body.lastName.isEmpty()) {
                user.setLastName(body.lastName);
            }

            if (body.firstName != null && !body.firstName.isEmpty()) {
                user.setFirstName(body.firstName);
            }

            if (body.gender != null) {
                user.setGender(body.gender);
            }

            if (body.email != null && !body.email.isEmpty()) {

                List<DeliveryMan> _users = userService.getAllWithFilterColumn("email", body.email);

                if (!_users.isEmpty() && !_users.get(0).getId().equals(deliveryManId)) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Cette adresse email est déjà utilisée");
                    response.setStatusMessage("ERROR_DATA_NOT_VALID");
                    return Response.status(200).entity(response).build();
                }

                user.setEmail(body.email);
            }
            if (body.phone != null && !body.phone.isEmpty()) {

                List<DeliveryMan> _users = userService.getAllWithFilterColumn("phone", body.phone);

                if (!_users.isEmpty() && !_users.get(0).getId().equals(deliveryManId)) {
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
    @RolesAllowed({"DeliveryMan"})
    public Response updateTokenFirebase(TokenRequestBody body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            DeliveryMan user = userService.getEntity(deliveryManId);

            Device device = new Device();
            List<Device> devices = deviceService.getAllWithFilterColumn("userId", deliveryManId);

            if (!devices.isEmpty()) {
                device = devices.get(0);
            } else {
                device.setUserId(deliveryManId);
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
    @RolesAllowed({"DeliveryMan"})
    public Response getShops() {
        return null;
    }

    @Override
    @RolesAllowed({"DeliveryMan"})
    public Response selectShop(String shopId) {
        return null;
    }

    @Override
    @RolesAllowed({"DeliveryMan"})
    public Response getNotifications(
            Integer limit,
            Integer page,
            String filter,
            String orderBy,
            String orderType
    ) {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);

            DeliveryMan user = userService.getEntity(deliveryManId);

            response.setData(notificationService.getAllWithFilterColumn("receiverId", deliveryManId, null, limit, page, orderBy, orderType));
            response.setStatusMessage("Notifications récupérées avec succès");
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération des notifications");
        }
        return Response.status(200).entity(response).build();
    }
}

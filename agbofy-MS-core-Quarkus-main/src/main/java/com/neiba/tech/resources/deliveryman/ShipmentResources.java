package com.neiba.tech.resources.deliveryman;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.commons.Utilities;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.features.deliveryman.IManShipmentFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.models.DeliveryMan;
import com.neiba.tech.data.models.Order;
import com.neiba.tech.data.request.deliveryman.UpdateShipmentRequest;
import com.neiba.tech.services.CloudFileService;
import com.neiba.tech.services.DeliveryManService;
import com.neiba.tech.services.DeviceService;
import com.neiba.tech.services.OrderService;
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

import java.time.LocalDateTime;
import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Map;
import java.util.Set;


@Default
@Path("delivery-man/shipment")
@RequestScoped
@Tag(name = "Delivery man shipment", description = "Api pour les ressources liées aux livraisons du livreur")
public class ShipmentResources implements IManShipmentFeature {


    @Inject
    Validator validator;
    @Inject
    DeliveryManService userService;
    @Inject
    CloudFileService cloudFileService;
    @Inject
    DeviceService deviceService;

    @Inject
    AppConfig appConfig;
    @Inject
    SMSNotificationService smsNotificationService;
    @Inject
    EmailNotificationService emailNotificationService;

    @Inject
    OrderService orderService;


    @Inject
    @Claim(standard = Claims.kid)
    String deliveryManId;


    @Override
    @RolesAllowed({"DeliveryMan"})
    public Response allShipments(Integer limit, Integer page, ORDER_STATUS status, String startDate, String endDate, String filter) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            DeliveryMan user = userService.getEntity(deliveryManId);

            limit = limit == null || limit == 0 ? 10 : limit;
            page = page == null || page == 0 ? 1 : page;

            OffsetDateTime start = null;
            OffsetDateTime end = null;
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss.SSSSSS");


            if (startDate != null && !startDate.isEmpty()) {
                // string format is Iso8601
                LocalDateTime dateTime = LocalDateTime.parse(startDate, formatter);
                start = OffsetDateTime.of(dateTime, OffsetDateTime.now().getOffset());
            }

            if (endDate != null && !endDate.isEmpty()) {
                // string format is Iso8601
                LocalDateTime dateTime = LocalDateTime.parse(endDate, formatter);
                end = OffsetDateTime.of(dateTime, OffsetDateTime.now().getOffset());
            }

            Pagination<Order> orders = orderService.getDeliveryManOrders(user, limit, page, start, end, filter, status);
            response.setData(orders);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("success");

        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue. Veuillez réessayer plus tard.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"DeliveryMan"})
    public Response updateStatus(UpdateShipmentRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            DeliveryMan user = userService.getEntity(deliveryManId);
            Map<String, Set> violations = new ValidatorFactory<UpdateShipmentRequest>(validator).validateModel(body);
            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("Les informations de connexion ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }

            Order order = orderService.getEntity(body.orderId);

            if (order == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("La commande n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            if (!order.getDeliveryManId().equals(user.getId())) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Vous n'êtes pas autorisé à effectuer cette action.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            order.setStatus(body.status);
            if (body.status.equals(ORDER_STATUS.DELIVERED)) {

                // check OTP
                if (order.getOtp() != null) {
                    if (body.otp == null || body.otp.isEmpty()) {
                        response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                        response.setData("Le code de confirmation est requis.");
                        response.setStatusMessage("ERROR_DATA_NOT_VALID");
                        return Response.status(200).entity(response).build();
                    }

                    String otp = body.otp + order.getClientId();
                    otp = Utilities.hashData(otp);
                    if (!otp.equals(order.getOtp())) {
                        response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                        response.setData("Le code de confirmation est incorrect.");
                        response.setStatusMessage("ERROR_DATA_NOT_VALID");
                        return Response.status(200).entity(response).build();
                    }

                }
                order.setReelDeliveryDate(OffsetDateTime.now());
                // send notification to shop
            }
            order.setDeliveryComment(body.comment);
            orderService.updateEntity(order);

            response.setData(order);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Statut de la commande mis à jour avec succès.");
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue. Veuillez réessayer plus tard.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"DeliveryMan"})
    public Response getShipmentById(String id) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            DeliveryMan user = userService.getEntity(deliveryManId);
            if (user == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("L'identifiant de la commande est requis.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            Order order = orderService.getEntity(id);
            if (order == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("La commande n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            response.setData(order);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("success");
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue. Veuillez réessayer plus tard.");
        }
        return Response.status(200).entity(response).build();
    }
}

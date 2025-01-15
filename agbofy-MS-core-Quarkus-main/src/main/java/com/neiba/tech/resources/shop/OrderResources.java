package com.neiba.tech.resources.shop;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.commons.Utilities;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.models.DeliveryMan;
import com.neiba.tech.data.models.Order;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.data.models.User;
import com.neiba.tech.data.request.ExportDataRequest;
import com.neiba.tech.data.request.IllustrationRequest;
import com.neiba.tech.data.request.shop.AssignToDeliveryManRequest;
import com.neiba.tech.data.request.shop.ChangeOrderStatusRequest;
import com.neiba.tech.services.*;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claim;
import org.eclipse.microprofile.jwt.Claims;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;
import org.jboss.resteasy.reactive.RestQuery;

import java.time.Instant;
import java.time.LocalDateTime;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Default
@Path("shop/orders")
@RequestScoped
@RolesAllowed({"Customer"})
@Tag(name = "Commande", description = "Gestion des commandes d'une boutique")
public class OrderResources extends BaseControllerApi<OrderService> {
    @Inject
    ShopService shopService;

    @Inject
    OrderService serviceImpl;
    @Inject
    DeliveryManService deliveryManService;
    @Inject
    NotificationService notificationService;
    @Inject
    OrderService orderService;

    @Inject
    UserService userService;

    @Inject
    Validator validator;
    @Inject
    @Claim(standard = Claims.kid)
    String customerId;
    @Inject
    @Claim("shopId")
    String shopId;


    @Override
    public Response putOfflineById(String id) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            Order entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            return super.putOfflineById(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état de la commande.");
        }
        return Response.status(200).entity(response).build();

    }

    @Override
    public Response putOnlineById(String id) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            Order entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            return super.putOnlineById(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état de la commande.");
        }
        return Response.status(200).entity(response).build();

    }

    @Override
    public Response findAll(Integer limit, Integer page, String filter, String orderBy, String orderType) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;

            Pagination<Order> pagination = serviceImpl.getAllForShop(shopId, filter, limit, page, orderBy, orderType).getData();
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            response.setData(pagination);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des Orders.");
        }
        return Response.status(200).entity(response).build();

    }

    @Path(value = "/filter")
    @GET
    @Operation(summary = "Récupère la liste de tous les éléments avec des filtres avancés",
            description = "La liste de tous les éléments  avec des filtres avancés")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response filter(
            @RestQuery("status") String status,
            @RestQuery("deliveryManId") String deliveryManId,
            @RestQuery("categoryId") String categoryId,
            @RestQuery("startDate") String startDate, // 2021-01-01
            @RestQuery("endDate") String endDate,
            @RestQuery("limit") Integer limit, @RestQuery("page") Integer page, @RestQuery("filter") String filter,
            @RestQuery("orderBy") String orderBy, @RestQuery("orderType") String orderType
    ) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;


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

            ORDER_STATUS _status = null;
            if (status != null && !status.isEmpty()) {
                _status = ORDER_STATUS.valueOf(status);
            }

            Pagination<Order> pagination = serviceImpl.getAllForShop(shopId, start, end, filter,
                    deliveryManId,
                    categoryId,
                    _status, limit, page, orderBy, orderType).getData();
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            response.setData(pagination);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des Orders.");
        }
        return Response.status(200).entity(response).build();

    }

    private void validateShopData(Shop shop) throws ShopDataUnauthorizeException {
        if (shop == null) {
            throw new ShopDataUnauthorizeException("Vous n'avez pas de boutique.");
        }
        if (!shop.getCustomerId().equals(customerId)) {
            throw new ShopDataUnauthorizeException();
        }
    }

    @Override
    public Response findAllTrash(Integer limit, Integer page, String filter, String orderBy, String orderType) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;

            Pagination<Order> pagination = serviceImpl.getAllTrashForShopId(shopId, filter, limit, page, orderBy, orderType).getData();
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            response.setData(pagination);


        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des Orders.");
        }
        return Response.status(200).entity(response).build();

    }

    @Override
    public Response findById(String id) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            Order entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            response.setData(entity);


        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération de l'Order.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response deleteOne(String id) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            Order entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            return super.deleteOne(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la suppression de l'Order.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response activeOne(String id, int state) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            Order entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            return super.activeOne(id, state);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'activation de l'Order.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response uploadIllustrator(String entryId, IllustrationRequest body) throws Exception {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            Order entry = serviceImpl.getEntity(entryId);

            if (!entry.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }

            return super.uploadIllustrator(entryId, body);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'upload de l'illustration.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response dropDown(Integer limit, Integer page, String filter) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);


            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;
            List<Object> data = serviceImpl.dropDownForShopId(shopId, filter, limit, page);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            response.setData(data);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des Orders.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response exportData(ExportDataRequest body) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            return super.exportData(body);


        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'exportation des données.");
        }
        return Response.status(200).entity(response).build();
    }


    @Path("assign-to-deliveryman/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Assigner une commande à un livreur.",
            description = "Permet à un marchant d'assigner une commande à un livreur.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response assignToDeliveryMan(
            @PathParam("id") String id,
            AssignToDeliveryManRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            Map<String, Set> violations = new ValidatorFactory<AssignToDeliveryManRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            Order order = serviceImpl.getEntity(id);
            if (!order.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }

            DeliveryMan deliveMan = deliveryManService.getEntity(body.deliveryManId);

            order.setDeliveryManId(body.deliveryManId);
            if (body.deliveryDate != null) {
                Instant instant = body.deliveryDate.atStartOfDay().toInstant(ZoneOffset.UTC);
                OffsetDateTime deliveryDate = OffsetDateTime.ofInstant(instant, ZoneOffset.UTC);
                order.setDeliveryDate(deliveryDate);
            }
            orderService.updateEntity(order);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            response.setData(order);

            try {
                notificationService.notifyOrderAssign(order, order.getClient(), shop, deliveMan);
            } catch (Exception e) {
                e.printStackTrace();
            }


        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_SHOP_NOT_AVAILABLE);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'assignation de la commande.");
        }
        return Response.status(200).entity(response).build();
    }

    @Path("change-status/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Change l'état d'une commande.",
            description = "Permet à un marchant de changer l'état d'une commande.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response changeDeliveryStatus(
            @PathParam("id") String id,
            ChangeOrderStatusRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            Map<String, Set> violations = new ValidatorFactory<ChangeOrderStatusRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }


            Order order = serviceImpl.getEntity(id);
            if (!order.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }

            order.setStatus(body.status);
            order.setDeliveryFee(body.deliveryFee);
            order.setCancelReason(body.reason);
            if (body.deliveryDate != null) {
                Instant instant = body.deliveryDate.atStartOfDay().toInstant(ZoneOffset.UTC);
                OffsetDateTime deliveryDate = OffsetDateTime.ofInstant(instant, ZoneOffset.UTC);
                order.setDeliveryDate(deliveryDate);
            }

            if (body.status == ORDER_STATUS.ACCEPTED) {

                String code = Utilities.generateOTPCode(4);
                String otp = code + (order.getClientId());
                otp = Utilities.hashData(otp);
                order.setOtp(otp);

                // send OTP sms
                notificationService.sendOrderAcceptedSms(order, code);
            }

            orderService.updateEntity(order);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            response.setData(order);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_SHOP_NOT_AVAILABLE);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors du changement de l'état de la commande.");
        }
        return Response.status(200).entity(response).build();
    }
}

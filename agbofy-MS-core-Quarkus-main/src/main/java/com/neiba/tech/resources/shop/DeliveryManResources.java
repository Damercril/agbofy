package com.neiba.tech.resources.shop;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.config.FOLDERS;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.models.*;
import com.neiba.tech.data.request.DeliveryManFormRequest;
import com.neiba.tech.data.request.DeliveryManRequest;
import com.neiba.tech.data.request.ExportDataRequest;
import com.neiba.tech.data.request.IllustrationRequest;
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
import org.jboss.resteasy.reactive.multipart.FileUpload;

import java.time.LocalDateTime;
import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Default
@Path("shop/delivery-men")
@RequestScoped
@RolesAllowed({"Customer"})
@Tag(name = "Livreurs", description = "Gestion des livreurs  d'une boutique")
public class DeliveryManResources extends BaseControllerApi<DeliveryManService> {
    @Inject
    ShopService shopService;

    @Inject
    DeliveryManService serviceImpl;
    @Inject
    CloudFileService cloudFileService;
    @Inject
    OrderService orderService;

    @Inject
    UserService userService;
    @Inject
    AddressService addressService;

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
            DeliveryMan entity = serviceImpl.getEntity(id);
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
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état du livreur.");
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
            DeliveryMan entity = serviceImpl.getEntity(id);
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
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état du livreur.");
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

            Pagination<DeliveryMan> pagination = serviceImpl.getAllForShop(shopId, filter, limit, page, orderBy, orderType).getData();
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
            response.setStatusMessage("Une erreur est de la récupération des livreurs.");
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

            Pagination<DeliveryMan> pagination = serviceImpl.getAllTrashForShopId(shopId, filter, limit, page, orderBy, orderType).getData();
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération des livreurs.");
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
            DeliveryMan entity = serviceImpl.getEntity(id);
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération du livreur.");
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
            DeliveryMan entity = serviceImpl.getEntity(id);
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
            response.setStatusMessage("Une erreur est survenue lors de la suppression du livreur.");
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

            DeliveryMan entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            entity.setOnline(state == 1);
            serviceImpl.updateEntity(entity);
            return super.activeOne(id, state);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors  de l'activation du livreur.");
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

            DeliveryMan entry = serviceImpl.getEntity(entryId);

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
            response.setStatusMessage("Une erreur est survenue lors de la récupération des livreurs.");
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
            response.setStatusMessage("Une erreur est survenue lors de l'export des données.");
        }
        return Response.status(200).entity(response).build();
    }


    @Path("new")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Création d'un nouveau livreur.",
            description = "Permet à un marchant de créer un nouveau livreur.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response createEntity(DeliveryManFormRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);


            Map<String, Set> violations = new ValidatorFactory<DeliveryManFormRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            // verify already exist
            List<DeliveryMan> deliveryMans = serviceImpl.getAllWithFilterColumn("phone", body.phone);
            if (!deliveryMans.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Le numéro de téléphone est déjà utilisé");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }
            // check if exist if email not null
            if (body.email != null && !body.email.isEmpty()) {
                deliveryMans = serviceImpl.getAllWithFilterColumn("email", body.email);
                if (!deliveryMans.isEmpty()) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Cette adresse email est déjà utilisée");
                    response.setStatusMessage("ERROR_DATA_NOT_VALID");
                    return Response.status(200).entity(response).build();
                }
            }

            DeliveryMan entity = new DeliveryMan();
            entity.setShopId(shopId);
            entity.setFirstName(body.firstName);
            entity.setLastName(body.lastName);
            entity.setPhone(body.phone);
            entity.setEmail(body.email);

            Address address = new Address();

            entity.setAddressId(addressService.createOne(address));

            entity.setPublic(false);
            entity.setOnline(true);
            entity.setGender(body.gender);

            if (body.avatar != null) {
                entity.setAvatar(cloudFileService.extractImage(body.avatar, FOLDERS.DELIVERYMAN));
            }
            if (body.identities != null) {
                List<String> ids = new ArrayList<>();
                for (FileUpload identity : body.identities) {
                    ids.add(cloudFileService.extractImage(identity, FOLDERS.DELIVERYMAN_ID));
                }
                entity.setIdentities(ids);
            }

            entity.setId(serviceImpl.createOne(entity));

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Le livreur a été créé avec succès.");
            response.setData(entity);
        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la création d'un nouveau livreur.");
        }
        return Response.status(200).entity(response).build();
    }


    @Path("edit/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Edition d'un livreur.",
            description = "Permet à un marchant de modifier un livreur.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response editEntity(
            @PathParam("id") String id, DeliveryManRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);


            Map<String, Set> violations = new ValidatorFactory<DeliveryManRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            DeliveryMan entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            // verify existing
            List<DeliveryMan> deliveryMans = serviceImpl.getAllWithFilterColumn("phone", body.phone);
            if (!deliveryMans.isEmpty() && !deliveryMans.get(0).getId().equals(id)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Le numéro de téléphone est déjà utilisé");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            // check if exist if email not null
            if (body.email != null && !body.email.isEmpty()) {
                deliveryMans = serviceImpl.getAllWithFilterColumn("email", body.email);
                if (!deliveryMans.isEmpty() && !deliveryMans.get(0).getId().equals(id)) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Cette adresse email est déjà utilisée");
                    response.setStatusMessage("ERROR_DATA_NOT_VALID");
                    return Response.status(200).entity(response).build();
                }
            }

            entity.setFirstName(body.firstName);
            entity.setLastName(body.lastName);
            entity.setPhone(body.phone);
            entity.setEmail(body.email);
            entity.setGender(body.gender);
            entity.setOnline(body.online);

            serviceImpl.updateEntity(entity);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Le livreur a été modifié avec succès.");
            response.setData(entity);
        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'édition d'un livreur.");
        }
        return Response.status(200).entity(response).build();
    }


    @RolesAllowed({"Customer"})
    @Path("get-stats/{id}")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Récupérer les statistiques d'un livreur.",
            description = "Permet de récupérer les statistiques d'un livreur.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response getStats(
            @PathParam("id")
            @Schema(
                    description = "Identifiant du livreur",
                    required = true
            )
            String deliveryManId,
            @QueryParam("startDate") String startDate,
            @QueryParam("endDate") String endDate
    ) {
        ApiResponse<Object> response = new ApiResponse<>();
        try {

            Shop shop = shopService.getEntity(shopId);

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

            String[] columns = new String[]{"shopId", "deliveryManId"};
            Object[] values = new String[]{shopId, deliveryManId};

            Map<String, Object> stats = new HashMap<>();

            List<Order> orders = orderService.allForPropsBetweenDates(start, end, columns, values);
            orders = orders == null ? new ArrayList<>() : orders;

            Long articleSold = orders.stream().filter(order -> order.getStatus() == ORDER_STATUS.DELIVERED).mapToLong(order -> order.getArticlesCartList() == null ? 0L : order.getArticlesCartList().stream().mapToLong(item -> item == null || item.getQuantity() == null ? 0L : item.getQuantity()).sum()).sum();
            stats.put("totalArticlesSold", articleSold);
            stats.put("totalOrders", orderService.countForPropsBetweenDates(start, end, columns, values));


            stats.put("totalDeliveredOrders", orderService.countForPropsBetweenDates(start, end, new String[]{"shopId", "status", "deliveryManId"}, new String[]{shopId, "DELIVERED", deliveryManId}));
            stats.put("totalCanceledOrders", orderService.countForPropsBetweenDates(start, end, new String[]{"shopId", "status", "deliveryManId"}, new String[]{shopId, "CANCEL", deliveryManId}));
            stats.put("totalDeliveriesInProgress", orderService.countForPropsBetweenDates(start, end, new String[]{"shopId", "status", "deliveryManId"}, new String[]{shopId, "ONGOING", deliveryManId}));
            stats.put("totalDeliveriesNews", orderService.countForPropsBetweenDates(start, end, new String[]{"shopId", "status", "deliveryManId"}, new String[]{shopId, "CREATED", deliveryManId}));

            stats.put("orderGroupingByDate", orderService.countGroupingByProp(start, end, "createdAt", columns, values));
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(stats);
            response.setStatusMessage("Statistiques récupérées avec succès");
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération des statistiques");
        }
        return Response.status(200).entity(response).build();
    }

}

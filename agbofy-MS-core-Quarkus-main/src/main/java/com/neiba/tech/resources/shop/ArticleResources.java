package com.neiba.tech.resources.shop;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.LANGUAGE;
import com.neiba.tech.data.models.Article;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.data.models.User;
import com.neiba.tech.data.request.ArticleFormRequest;
import com.neiba.tech.data.request.ArticleRequest;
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
import org.jboss.resteasy.reactive.RestQuery;

import java.util.*;

@Default
@Path("shop/articles")
@RequestScoped
@RolesAllowed({"Customer"})
@Tag(name = "Articles", description = "Gestion des articles d'une boutique")
public class ArticleResources extends BaseControllerApi<ArticleService> {
    @Inject
    ShopService shopService;

    @Inject
    ArticleService serviceImpl;
    @Inject
    CloudFileService cloudFileService;

    @Inject
    UserService userService;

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
    public Response putOfflineById(String id) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            Article entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            notificationService.notifyShopItemChange("ARTICLE_OFFLINE", id, shopId);

            return super.putOfflineById(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état de l'article.");
        }
        return Response.status(200).entity(response).build();

    }

    @Override
    @RolesAllowed({"Customer"})
    public Response putOnlineById(String id) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            Article entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            notificationService.notifyShopItemChange("ARTICLE_ONLINE", id, shopId);

            return super.putOnlineById(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état de l'article.");
        }
        return Response.status(200).entity(response).build();

    }

    @Override
    @RolesAllowed({"Customer"})
    public Response findAll(Integer limit, Integer page, String filter, String orderBy, String orderType) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;

            Pagination<Article> pagination = serviceImpl.getAllForShop(shopId, filter, limit, page, orderBy, orderType).getData();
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des articles.");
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
    @RolesAllowed({"Customer"})
    public Response findAllTrash(Integer limit, Integer page, String filter, String orderBy, String orderType) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;

            Pagination<Article> pagination = serviceImpl.getAllTrashForShopId(shopId, filter, limit, page, orderBy, orderType).getData();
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des articles.");
        }
        return Response.status(200).entity(response).build();

    }

    @Override
    @RolesAllowed({"Customer"})
    public Response findById(String id) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);
            Article entity = serviceImpl.getEntity(id);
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération de l'article.");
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
            Article entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            notificationService.notifyShopItemChange("ARTICLE_DELETE", id, shopId);

            return super.deleteOne(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la suppression de l'article.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response activeOne(String id, int state) {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            Article entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            notificationService.notifyShopItemChange("ARTICLE_ACTIVE", id, shopId);

            return super.activeOne(id, state);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'activation de l'article.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response uploadIllustrator(String entryId, IllustrationRequest body) throws Exception {

        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            Article entry = serviceImpl.getEntity(entryId);

            if (!entry.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            notificationService.notifyShopItemChange("ARTICLE_UPDATE", entryId, shopId);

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
    @RolesAllowed({"Customer"})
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des articles.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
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


    @Path("new")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Création d'un nouvel article.",
            description = "Permet à un marchant de créer un nouvel article.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response createEntity(ArticleFormRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            Map<String, Set> violations = new ValidatorFactory<ArticleFormRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }
            Article entity = new Article();
            entity = serviceImpl.createEntity(entity, body);
            entity.setShopId(shopId);
            serviceImpl.createOne(entity);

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
            response.setStatusMessage("Une erreur est survenue lors de la création d'un nouvel article.");
        }
        return Response.status(200).entity(response).build();
    }


    @Path("edit/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Edition d'un article.",
            description = "Permet à un marchant de modifier un article.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response editEntity(
            @PathParam("id") String id, ArticleRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);

            Map<String, Set> violations = new ValidatorFactory<ArticleRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            Article article = serviceImpl.getEntity(id);
            if (!article.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            article.setName(new LocalizedString(LANGUAGE.FR, body.name));
            article.setDescription(new LocalizedString(LANGUAGE.FR, body.description));
            article.setPrice(body.price);
            article.setQuantity(body.quantity);
            if (body.category.length() > 127)
                throw new Exception("La catégorie principale n'est pas valide");

            article.setMainCategoryId(body.category);
            Set<String> otherCategories = new HashSet<>();
            if (body.otherCategories != null) {
                // voir s'il existe un seul ID depassant les 127 caractère
                if (Arrays.stream(body.otherCategories).anyMatch(
                        it -> it.length() > 127
                )) {
                    throw new Exception("L'une des catégories sécondaire est  invalide");
                }
                otherCategories.addAll(List.of(body.otherCategories));
            }
            article.setOtherCategoryIds(otherCategories);
            article.setShopId(shopId);
            serviceImpl.updateEntity(article);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            response.setData(article);

            notificationService.notifyShopItemChange("ARTICLE_UPDATE", id, shopId);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'édition d'un article.");
        }
        return Response.status(200).entity(response).build();
    }

    @Path("/filter")
    @GET
    @Operation(summary = "Récupère la liste des articles d'une boutique.",
            description = "Permet de récupérer la liste des articles d'une boutique avec des options de pagination et de filtre.")
    @APIResponse(
            responseCode = "200",
            description = "success",
            content = {
                    @Content(
                            mediaType = "application/json",
                            schema = @Schema(implementation = ApiResponse.class)
                    )
            }
    )
    @RolesAllowed({"Customer"})
    public Response filterAll(@RestQuery("limit") Integer limit,
                              @RestQuery("page") Integer page,
                              @RestQuery("minAmount") Integer minAmount,
                              @RestQuery("maxAmount") Integer maxAmount,
                              @RestQuery("categoryId") String categoryId,
                              @RestQuery("filter") String filter,
                              @RestQuery("orderBy") String orderBy,
                              @RestQuery("orderType") String orderType
    ) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;

            Pagination<Article> articles = serviceImpl.getAllForShop(shopId, limit, page, minAmount, maxAmount, categoryId, filter, orderBy, orderType);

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

}

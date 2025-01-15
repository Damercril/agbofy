package com.neiba.tech.resources.shop;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.config.FOLDERS;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.LANGUAGE;
import com.neiba.tech.data.models.ArticleCategory;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.data.models.User;
import com.neiba.tech.data.request.CategoryFormRequest;
import com.neiba.tech.data.request.CategoryRequest;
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

import java.util.List;
import java.util.Map;
import java.util.Set;

@Default
@Path("shop/categories")
@RequestScoped
@RolesAllowed({"Customer"})
@Tag(name = "Categories d'article", description = "Gestion des categories d'article")
public class CategoryResources extends BaseControllerApi<ArticleCategoryService> {
    @Inject
    ShopService shopService;

    @Inject
    ArticleCategoryService serviceImpl;
    @Inject
    NotificationService notificationService;
    @Inject
    CloudFileService cloudFileService;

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
            ArticleCategory entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }

            notificationService.notifyShopItemChange("CATEGORY_OFFLINE", id, shopId);

            return super.putOfflineById(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état de la catégorie.");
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
            ArticleCategory entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            notificationService.notifyShopItemChange("CATEGORY_ONLINE", id, shopId);

            return super.putOnlineById(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état de la catégorie.");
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

            Pagination<ArticleCategory> pagination = serviceImpl.getAllForShop(shopId, filter, limit, page, orderBy, orderType).getData();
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des catégories.");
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

            Pagination<ArticleCategory> pagination = serviceImpl.getAllTrashForShopId(shopId, filter, limit, page, orderBy, orderType).getData();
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération  de la corbeille.");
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
            ArticleCategory entity = serviceImpl.getEntity(id);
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
            response.setStatusMessage("Une erreur est survenue de la récupération de la catégorie.");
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
            ArticleCategory entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            notificationService.notifyShopItemChange("CATEGORY_DELETE", id, shopId);

            return super.deleteOne(id);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue de la suppression de la catégorie.");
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

            ArticleCategory entity = serviceImpl.getEntity(id);
            if (!entity.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }
            notificationService.notifyShopItemChange("CATEGORY_ACTIVE", id, shopId);

            return super.activeOne(id, state);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'état de la catégorie.");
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

            ArticleCategory entry = serviceImpl.getEntity(entryId);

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
            response.setStatusMessage("Une erreur est survenue de la mise à jour de l'image de la catégorie.");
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
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la liste des catégories.");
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


    @Path("new")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Création d'une nouvelle catégorie d'article.", description = "Permet à un marchant de créer une nouvelle catégorie d'article.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response createEntity(CategoryFormRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);


            Map<String, Set> violations = new ValidatorFactory<CategoryFormRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            // check already used
            List<ArticleCategory> _categories = serviceImpl.getAllWithFilterColumn("name.value", body.name);

            if (!_categories.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cette catégorie existe déjà");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            ArticleCategory category = new ArticleCategory();
            category.setName(new LocalizedString(LANGUAGE.FR, body.name));
            category.setDescription(new LocalizedString(LANGUAGE.FR, body.description));
            category.setShopId(shopId);

            if (body.image != null) {
                category.setImage(cloudFileService.extractImage(body.image, FOLDERS.CATEGORY));
            }

            serviceImpl.createOne(category);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la création de la catégorie.");
        }
        return Response.status(200).entity(response).build();
    }


    @Path("edit/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Edition d'une catégorie d'article.", description = "Permet à un marchant de modifier une catégorie d'article.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response editEntity(@PathParam("id") String id, CategoryRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            User user = userService.getEntity(customerId);

            Shop shop = shopService.getEntity(shopId);
            validateShopData(shop);


            Map<String, Set> violations = new ValidatorFactory<CategoryRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            ArticleCategory category = serviceImpl.getEntity(id);

            if (!category.getShopId().equals(shopId)) {
                throw new ShopDataUnauthorizeException();
            }

            // check name already used
            category.setName(new LocalizedString(LANGUAGE.FR, body.name));
            category.setDescription(new LocalizedString(LANGUAGE.FR, body.description));
            category.setParentId(body.parentId);

            serviceImpl.updateEntity(category);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("La catégorie a été modifiée avec succès.");
            response.setData(category);

            notificationService.notifyShopItemChange("CATEGORY_DELETE", id, shopId);

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la modification de la catégorie.");
        }
        return Response.status(200).entity(response).build();
    }


}

package com.neiba.tech.resources.client;

import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.client.IShopCategoryFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.ArticleCategory;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.services.ArticleCategoryService;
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
@Path("mobile/client/shop-category")
@RequestScoped
@Tag(name = "Client shop category",
        description = "Ends points pour la gestion des catégories des boutiques")
public class ShopCategoryResource implements IShopCategoryFeature {

    @Inject
    ShopService shopService;

    @Inject
    ArticleCategoryService articleCategoryService;

    @Inject
    UserService userService;

    @Inject
    Validator validator;
    @Inject
    @Claim("shopId")
    String shopId;

    @Override
    @RolesAllowed({"Public-shop", "Client"})
    public Response findAll(Integer limit, Integer page, String filter, String orderBy, String orderType) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);

            List<ArticleCategory> categories = articleCategoryService.getAllForShopId(shopId, filter, 500, 1);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(categories);
            response.setStatusMessage("Liste des catégories de la boutique " + shop.getName());
        } catch (ShopDataUnauthorizeException e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_SHOP_NOT_AVAILABLE);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de l'exportation des données.");
        }
        return Response.status(200).entity(response).build();
    }
}

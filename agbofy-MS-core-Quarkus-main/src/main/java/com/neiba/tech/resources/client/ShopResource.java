package com.neiba.tech.resources.client;

import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.features.client.IMobileShopFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.services.AddressService;
import com.neiba.tech.services.ArticleService;
import com.neiba.tech.services.ShopService;
import com.neiba.tech.services.UserService;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claim;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;


@Default
@Path("mobile/shop")
@RequestScoped
@Tag(name = "Shop resource",
        description = "Ends points pour la recuperation des données des boutiques")
public class ShopResource implements IMobileShopFeature {

    @Inject
    ShopService shopService;
    @Inject
    AddressService addressService;

    @Inject
    ArticleService articleService;

    @Inject
    UserService userService;

    @Inject
    Validator validator;
    @Inject
    @Claim("shopId")
    String shopId;

    @Override
    @RolesAllowed({"Public-shop", "Client"})
    public Response getInformations() {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(shopService.getEntity(shopId));
            response.setStatusMessage("Boutique récupérée avec succès");
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la boutique");
        }
        return Response.status(200).entity(response).build();
    }
}

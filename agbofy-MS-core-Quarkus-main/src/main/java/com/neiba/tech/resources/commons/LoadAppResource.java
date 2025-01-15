package com.neiba.tech.resources.commons;


import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.data.request.AppRequestConfigurationRequest;
import com.neiba.tech.services.ShopService;
import io.smallrye.jwt.build.Jwt;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import java.time.Instant;

@Default
@Path("commons")
@RequestScoped
@Tag(name = "Commons", description = "Api pour les ressources communes")
public class LoadAppResource {

    @Inject
    ShopService shopService;

    @Path(value = "retrieve-config")
    @POST
    public Response loadAppConfiguration(AppRequestConfigurationRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            if (body.domaine == null && body.subDomain == null) {
                throw new RuntimeException("Domaine et sous domaine sont obligatoires");
            }

            Shop shop = shopService.getOneEntityByColumnProperty("localDomain", body.subDomain);
            if (shop == null) {
                shop = shopService.getOneEntityByColumnProperty("domain", body.domaine);
            }

            if (shop == null) {
                throw new RuntimeException("Aucune boutique trouvée");
            }

            if (shop.getIsActive() == false || shop.getDeleted() == true) {
                throw new RuntimeException("Cette boutique n'est pas active");
            }


            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(shop.getId())
                    .groups("Public-shop")
                    .claim("shopId", shop.getId())
                    .expiresAt(expired).sign();

            response.setData(token);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Configuration de la boutique " + shop.getName());
        } catch (Exception e) {
            response.setStatusCode(500);
            response.setStatusMessage(e.getMessage());
            e.printStackTrace();
        }
        return Response.status(200).entity(response).build();
    }
}

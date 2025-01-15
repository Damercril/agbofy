package com.neiba.tech.resources.commons;

import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.Feature;
import com.neiba.tech.data.models.Offer;
import com.neiba.tech.data.models.OfferType;
import com.neiba.tech.services.FeatureService;
import com.neiba.tech.services.OfferService;
import com.neiba.tech.services.OfferTypeService;
import com.neiba.tech.services.ShopService;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import java.util.List;
import java.util.Map;

@Default
@Path("commons/subscription")
@RequestScoped
@Tag(name = "Commons", description = "Api pour les ressources communes")
public class SubscriptionResources {

    @Inject
    ShopService shopService;
    @Inject
    OfferService OfferService;

    @Inject
    OfferTypeService offerTypeService;

    @Inject
    FeatureService featureService;

    @Path(value = "load-suscription-plan")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Récupère les plans d'abonnements", description = "Permet à un marchant de récupérer les plans d'abonnements et les fonctionnalités associées")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response loadSubscriptionsPlans() {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            List<Offer> offers = OfferService.getAllWithFilterColumn(new String[]{"isPublic", "deleted"}, new Object[]{true, false});
            List<OfferType> offerTypes = offerTypeService.getAllActive("", 100, 1).getItems();
            List<Feature> features = featureService.getAllActive("", 100, 1).getItems();

            Map<String, Object> data = Map.of("offers", offers, "offerTypes", offerTypes, "features", features);
            response.setData(data);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Les plans d'abonnements ont été chargés avec succès");
        } catch (Exception e) {
            response.setStatusCode(500);
            response.setStatusMessage(e.getMessage());
            e.printStackTrace();
        }
        return Response.status(200).entity(response).build();
    }
}

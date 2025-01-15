package com.neiba.tech.resources.admin.shop;


import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.enums.PAYMENT_METHOD;
import com.neiba.tech.data.models.*;
import com.neiba.tech.data.request.ShopSubscriptionRequest;
import com.neiba.tech.services.*;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import java.util.Map;
import java.util.Set;

@Default
@Path("admin/shop/subscriptions")
@RequestScoped
@RolesAllowed({"Administrator"})
@Tag(name = "Shop subscriptions",
        description = "Gestion des abonnements des boutiques")
public class SubscriptionResources {


    @Inject
    Validator validator;


    @Inject
    OfferService offerService;

    @Inject
    SubscriptionService subscriptionService;

    @Inject
    PaymentService paymentService;


    @Inject
    ShopService shopService;

    @Inject
    UserService customerAccountService;

    @Path("new")
    @POST
    @RolesAllowed({"Administrator"})
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Créer un élément.", description = "Permet de créer un élément")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response createNewShopSubscriptionElement(ShopSubscriptionRequest body) {

        ApiResponse<Object> response = new ApiResponse<>();
        try {

            Map<String, Set> violations = new ValidatorFactory<ShopSubscriptionRequest>(validator).validateModel(body);
            if (!violations.isEmpty()) {
                throw new Exception("Données invalides");
            }
            Shop shop = shopService.getEntity(body.shopId);
            Offer offer = offerService.getEntity(body.offerId);

            if (offer == null) {

                response.setStatusMessage("Aucune offre ne correspond a cet ID");
                response.setStatusCode(400);
                return Response.status(200).entity(response).build();
            }

            if (shop == null) {
                response.setStatusMessage("Aucune boutique ne correspond a cet ID");
                response.setStatusCode(400);
                return Response.status(200).entity(response).build();
            }
            User customer = customerAccountService.getEntity(shop.getCustomerId());

            // get shop subscription


            Payment payment = new Payment();
            payment.setAmount(offer.getPrice().getPrice());
            payment.setCurrency(offer.getPrice().getCurrency());
            payment.setPaymentMode(PAYMENT_METHOD.CASH);
            payment.setPaymentType("Subscription");
            paymentService.createOne(payment);


            Subscription entity = subscriptionService.createNewSubscription(shop, customer, offer, payment);

            response.setStatusCode(200);
            response.setData(entity);
            response.setStatusMessage("Data");
        } catch (Exception ex) {
            response.setStatusCode(500);
            response.setData(null);
            response.setStatusMessage(ex.getMessage());
        }
        return Response.status(200).entity(response).build();
    }

}

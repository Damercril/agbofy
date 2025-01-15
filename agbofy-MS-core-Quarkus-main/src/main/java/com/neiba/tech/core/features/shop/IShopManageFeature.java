package com.neiba.tech.core.features.shop;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.shop.PublishAppRequestBody;
import com.neiba.tech.data.request.shop.ShopCreationFormRequest;
import com.neiba.tech.data.request.shop.ShopHoursRequest;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.jboss.resteasy.reactive.RestQuery;

public interface IShopManageFeature {

    // creation de shop
    @Path("create-shop")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Création d'une boutique.",
            description = "Permet à un marchant de créer une boutique.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response createShop(ShopCreationFormRequest body);

    // Supprimer une boutique
    @Path("delete-shop/{id}")
    @DELETE
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Suppression d'une boutique.",
            description = "Permet à un marchant de supprimer une boutique.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response deleteShop(@PathParam("id") String id);

    // Mise à jour d'une boutique
    @Path("update-shop/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Mise à jour d'une boutique.",
            description = "Permet à un marchant de mettre à jour une boutique.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response updateShop(@PathParam("id") String id, ShopCreationFormRequest body);


    // Mise à jour des horraires d'une boutique
    @Path("update-hours-shop/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Mise à jour les horraires d'une boutique.",
            description = "Permet à un marchant de mettre à jour les horraires d'une boutique.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response updateShopHours(@PathParam("id") String id, ShopHoursRequest body);


    @Path("infos")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Récupérer les informations d'une boutique.",
            description = "Permet de récupérer les informations d'une boutique.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response getInfos();


    @Path("get-stats")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Récupérer les statistiques d'une boutique.",
            description = "Permet de récupérer les statistiques d'une boutique.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response getStats(
            @QueryParam("startDate") String startDate,
            @QueryParam("endDate") String endDate
    );

    @Path("init-subscription-shop/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Initialiser l'abonnement d'une boutique.",
            description = "Permet d'initialiser l'abonnement d'une boutique.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response initSubscription(
            @PathParam("id") String subscriptionId
    );

    @Path("notifications")
    @GET
    @Operation(summary = "Récupère les notifications d'une boutique.",
            description = "Permet à une boutique de récupérer ses notifications."
    )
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
    @Produces(MediaType.APPLICATION_JSON)
    @RolesAllowed({"Customer"})
    Response getNotifications(@RestQuery("limit") Integer limit,
                              @RestQuery("page") Integer page,
                              @RestQuery("filter") String filter,
                              @RestQuery("orderBy") String orderBy,
                              @RestQuery("orderType") String orderType);

    @Path("publish-app")
    @POST
    @Operation(summary = "Publier une application.",
            description = "Soumettre une application pour publication."
    )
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
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @RolesAllowed({"Customer"})
    Response publishApp(PublishAppRequestBody body);

}

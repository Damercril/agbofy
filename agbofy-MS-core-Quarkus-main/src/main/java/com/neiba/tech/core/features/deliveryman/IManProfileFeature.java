package com.neiba.tech.core.features.deliveryman;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.TokenRequestBody;
import com.neiba.tech.data.request.customer.CustomerPasswordDefineRequest;
import com.neiba.tech.data.request.deliveryman.ManProfileFormRequest;
import jakarta.annotation.security.RolesAllowed;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.jboss.resteasy.reactive.RestQuery;

public interface IManProfileFeature {

    // recupération du profil
    @Path("profile")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Récupération du profil d'un livreur.",
            description = "Permet à un livreur de récupérer son profil.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response getProfile();

    // Demander la suppression de son compte
    @Path("delete-account")
    @DELETE
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Demande de suppression de compte.",
            description = "Permet à un livreur de demander la suppression de son compte.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response deleteAccount();

    // définir nouveau mot de passe
    @Path("define-new-password")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Changement de mot de passe.",
            description = "Permet à un livreur de changer son mot de passe.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response defineNewPassword(CustomerPasswordDefineRequest body);

    // edition du profil
    @Path("edit-profile")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Mise à jour du profil d'un livreur.",
            description = "Permet à un livreur de mettre à jour son profil.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response editProfile(ManProfileFormRequest body);

    @Path("update-token-firebase")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Mise à jour du token firebase d'un vendeur.",
            description = "Permet à un livreur de mettre à jour son token firebase.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response updateTokenFirebase(TokenRequestBody body);

    // Liste des boutiques d'un marchant
    @Path("shops")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Liste des boutiques d'un livreur.",
            description = "Permet à un livreur de lister ses boutiques.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response getShops();

    @Path("select-shop/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Selection d'une boutique.",
            description = "Permet à un livreur de se connecter à une de ses boutiques.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response selectShop(
            @PathParam("id") String shopId
    );


    @Path("notifications")
    @GET
    @Operation(summary = "Récupère les notifications d'un livreur.",
            description = "Permet à un livreur de récupérer ses notifications."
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

}

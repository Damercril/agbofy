package com.neiba.tech.core.features.customer;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.TokenRequestBody;
import com.neiba.tech.data.request.customer.CustomerPasswordDefineRequest;
import com.neiba.tech.data.request.customer.CustomerProfileFormRequest;
import com.neiba.tech.data.request.customer.RequestChangePasswordRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;

public interface ICustomerFeature {

    // recupération du profil
    @Path("profile")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Récupération du profil d'un vendeur.",
            description = "Permet à un marchant de récupérer son profil.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response getProfile();

    // Demander la suppression de son compte
    @Path("delete-account")
    @DELETE
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Demande de suppression de compte.",
            description = "Permet à un marchant de demander la suppression de son compte.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response deleteAccount();

    // définir nouveau mot de passe
    @Path("define-new-password")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Changement de mot de passe.",
            description = "Permet à un marchant de changer son mot de passe.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response defineNewPassword(CustomerPasswordDefineRequest body);

    // edition du profil
    @Path("edit-profile")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Mise à jour du profil d'un vendeur.",
            description = "Permet à un marchant de mettre à jour son profil.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response editProfile(CustomerProfileFormRequest body);

    @Path("update-token-firebase")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Mise à jour du token firebase d'un vendeur.",
            description = "Permet à un marchant de mettre à jour son token firebase.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response updateTokenFirebase(TokenRequestBody body);

    // Liste des boutiques d'un marchant
    @Path("shops")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Liste des boutiques d'un marchant.",
            description = "Permet à un marchant de lister ses boutiques.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response getShops();

    @Path("select-shop/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Selection d'une boutique.",
            description = "Permet à un marchant de se connecter à une de ses boutiques.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response selectShop(
            @PathParam("id") String shopId
    );

    @Path("log-out-shop")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Déconnecter d'une boutique.",
            description = "Permet à un marchant de se déconnecter d'une de ses boutiques.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response logOutShop();
}

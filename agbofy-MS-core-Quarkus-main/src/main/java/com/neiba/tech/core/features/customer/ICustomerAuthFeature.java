package com.neiba.tech.core.features.customer;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.AuthRequest;
import com.neiba.tech.data.request.customer.*;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;

public interface ICustomerAuthFeature {


    @Path("auth")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Authentification d'un marchant.",
            description = "Permet à un marchant de se connecter.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response auth(AuthRequest body);


    // changement de mot de passe
    @Path("request-change-password")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Demande de changement de mot de passe.",
            description = "Permet à un marchant de demander le changement de son mot de passe.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response requestChangePassword(RequestChangePasswordRequest body);

    // Change password for pre-customer
    @Path("change-password")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Changement de mot de passe",
            description = "Permet à un marchant de changer son mot de passe.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response changePasswordForPrCustomer(ChangePasswordRequest body);

    @Path("change-password-with-code")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Changement de mot de passe par code",
            description = "Permet à un marchant de changer son mot de passe par code.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response changePasswordForCode(ChangePasswordCodeRequest body);


    @Path("delete-account")
    @DELETE
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Suppression de compte marchand",
            description = "Permet à un marchant de supprimer son compte")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response deleteAccount();

    @Path("confirm/delete-account")
    @DELETE
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Confirmer la suppression de compte marchand",
            description = "Permet à un marchant de confirmer la suppression de son compte")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response confirmDeleteAccount();


}

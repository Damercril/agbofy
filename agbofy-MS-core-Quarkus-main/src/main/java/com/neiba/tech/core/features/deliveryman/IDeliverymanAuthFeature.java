package com.neiba.tech.core.features.deliveryman;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.AuthRequest;
import com.neiba.tech.data.request.customer.ChangePasswordCodeRequest;
import com.neiba.tech.data.request.customer.ChangePasswordRequest;
import com.neiba.tech.data.request.customer.RequestChangePasswordRequest;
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

public interface IDeliverymanAuthFeature {


    @Path("auth")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Authentification d'un livreur.",
            description = "Permet à un livreur de se connecter.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response auth(AuthRequest body);


    // changement de mot de passe
    @Path("request-change-password")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Demande de changement de mot de passe.",
            description = "Permet à un livreur de demander le changement de son mot de passe.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response requestChangePassword(RequestChangePasswordRequest body);

    // Change password for pre-customer
    @Path("change-password")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Changement de mot de passe",
            description = "Permet à un livreur de changer son mot de passe.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response changePassword(ChangePasswordRequest body);

    @Path("change-password-with-code")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Changement de mot de passe par code",
            description = "Permet à un livreur de changer son mot de passe par code.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response changePasswordForCode(ChangePasswordCodeRequest body);


    @Path("define-password")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Définition de mot de passe",
            description = "Permet à un livreur de changer son mot de passe")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response definePassword(ChangePasswordCodeRequest body);


}

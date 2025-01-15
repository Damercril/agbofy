package com.neiba.tech.core.features;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.BaseEntityModel;
import com.neiba.tech.data.request.ConfirmationRequest;
import com.neiba.tech.data.request.DefineNewPasswordRequest;
import com.neiba.tech.data.request.ForgotPasswordRequest;
import com.neiba.tech.data.request.RSAuthRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;

public interface IAuthentifiable<T, B extends BaseEntityModel, A extends BaseCrudService<B>> {
    @Path("login")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Connexion au compte.", description = "Permet de se connecter a son compte")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response login(T body);

    @Path("login-rs")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Connexion au compte grâce à une authentification RS.", description = "Permet de se connecter a son compte grâce à une authentification RS")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    default Response loginRS(RSAuthRequest body) {
        return Response.ok().build();
    }

    @Path("confirm-email")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Confirmation du compte.", description = "Permet de definir un mot de passe pour sont compte et valider son adresse mail")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    default Response confirmEmail(ConfirmationRequest body) {
        return Response.ok().build();
    }


    @Path("request-forgot-password")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Obtention d'un lien de réinitialisation de mot de passe.", description = "Permet d'obtenir un lien de definition d'un nouveau mot de passe")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    default Response requestForgotPassword(ForgotPasswordRequest body) {
        return Response.ok().build();
    }


    // Secure
    @Path("create-new-password")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Definition d'un mot de passe.", description = "Permet de definir un nouveau mot de passe. La personne pour qui on defini le mot de passe est retrouvable grace au BEARER.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    default Response createNewPassword(DefineNewPasswordRequest body) {
        return Response.ok().build();
    }

}

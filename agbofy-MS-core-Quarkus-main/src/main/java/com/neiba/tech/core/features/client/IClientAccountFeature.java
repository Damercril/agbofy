package com.neiba.tech.core.features.client;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.client.ClientLoginRequest;
import com.neiba.tech.data.request.client.ClientRegistrationRequest;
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

public interface IClientAccountFeature {

    // new order
    @Path("/register")
    @POST
    @Operation(summary = "Créer un nouveau compte client.",
            description = "Permet à un client de créer un nouveau compte.")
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
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    Response createAccount(ClientRegistrationRequest body);    // new order
    @Path("/login")
    @POST
    @Operation(summary = "Se connecter à un compte client.",
            description = "Permet à un client de se connecter à son compte.")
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
    @Consumes(MediaType.APPLICATION_JSON)
    @Produces(MediaType.APPLICATION_JSON)
    Response loginClient(ClientLoginRequest body);
}

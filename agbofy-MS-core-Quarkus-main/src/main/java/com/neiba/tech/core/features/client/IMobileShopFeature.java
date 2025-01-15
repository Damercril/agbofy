package com.neiba.tech.core.features.client;

import com.neiba.tech.data.ApiResponse;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;

public interface IMobileShopFeature {

    @Path( "/infos")
    @GET
    @Operation(summary = "Informations sur une boutique.",
            description = "Permet à un client de récupérer les informations d'une boutique."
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
    Response getInformations();
}

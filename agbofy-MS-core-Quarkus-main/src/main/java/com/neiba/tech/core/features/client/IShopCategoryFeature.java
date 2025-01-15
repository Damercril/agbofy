package com.neiba.tech.core.features.client;

import com.neiba.tech.data.ApiResponse;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.jboss.resteasy.reactive.RestQuery;

public interface IShopCategoryFeature {
    @Path("/find")
    @GET
    @Operation(summary = "Récupère la liste des catégories d'une boutique.",
            description = "Permet de récupérer la liste des catégories d'une boutique avec des options de pagination et de filtre.")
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
    Response findAll(@RestQuery("limit") Integer limit, @RestQuery("page") Integer page, @RestQuery("filter") String filter,
                     @RestQuery("orderBy") String orderBy,
                     @RestQuery("orderType") String orderType
    );

}

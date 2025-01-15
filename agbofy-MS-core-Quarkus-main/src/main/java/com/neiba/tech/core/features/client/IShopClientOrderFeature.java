package com.neiba.tech.core.features.client;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.client.NewOrderRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.jboss.resteasy.reactive.RestQuery;

public interface IShopClientOrderFeature {
    @Path("/find")
    @GET
    @Operation(summary = "Récupère la liste des commande d'un utilisateur.",
            description = "Permet à un client de récupérer la liste des commandes qu'il a effectué avec des options de pagination")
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
    Response findAll(@RestQuery("limit") Integer limit,
                     @RestQuery("page") Integer page,
                     @RestQuery("startDate") String startDate, // 2021-01-01
                     @RestQuery("endDate") String endDate, // 2021-01-01
                     @RestQuery("orderBy") String orderBy,
                     @RestQuery("orderType") String orderType
    );

    // new order
    @Path("/new")
    @POST
    @Operation(summary = "Créer une nouvelle commande.",
            description = "Permet à un client de créer une nouvelle commande.")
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
    Response newOrder(NewOrderRequest body);
}

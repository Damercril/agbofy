package com.neiba.tech.core.features.deliveryman;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.request.deliveryman.UpdateShipmentRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.jboss.resteasy.reactive.RestQuery;

public interface IManShipmentFeature {

    @Path("all")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Récupération des livraisons d'un livreur.",
            description = "Permet à un livreur de récupérer ses livraisons.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response allShipments(
            @RestQuery("limit") Integer limit,
            @RestQuery("page") Integer page,
            @RestQuery("status") ORDER_STATUS status,
            @RestQuery("startDate") String startDate,
            @RestQuery("endDate") String endDate,
            @RestQuery("filter") String filter
    );


    // Mettre à jour le statut de la livraison
    @Path("update-status")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Mise à jour du statut d'une livraison.",
            description = "Permet à un livreur de mettre à jour le statut d'une livraison.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response updateStatus(UpdateShipmentRequest body);


    // Mettre à jour le statut de la livraison
    @Path("{id}")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Livraison par id.",
            description = "Permet à un livreur de récupérer une livraison par son id.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response getShipmentById(@PathParam("id") String id);


}

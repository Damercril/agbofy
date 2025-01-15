package com.neiba.tech.core.features.client;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.client.ClientAddressRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;

public interface IClientDeliveryAddressFeature {


    // add delvery address
    @Path("/add-delivery-address")
    @POST
    @Operation(summary = "Ajouter une adresse de livraison.",
            description = "Permet à un client d'ajouter une adresse de livraison."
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
    Response addDeliveryAddress(ClientAddressRequest body);


    // liste des addresses de livraison
    @Path("/delivery-addresses")
    @GET
    @Operation(summary = "Récupère la liste des adresses de livraison d'un utilisateur.",
            description = "Permet à un client de récupérer la liste des adresses de livraison qu'il a enregistré."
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
    Response deliveryAddresses();


    // update delivery address
    @Path("/update-delivery-address/{id}")
    @PUT
    @Operation(summary = "Mise à jour d'une adresse de livraison.",
            description = "Permet à un client de mettre à jour une adresse de livraison."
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
    Response updateDeliveryAddress(
            @Schema(description = "Id de l'adresse de livraison à mettre à jour.", required = true)
            @PathParam("id") String addressId,
            ClientAddressRequest body);

    @Path("/delivery-address/{id}")
    @DELETE
    @Operation(summary = "Supprimer une adresse de livraison.",
            description = "Permet à un client de supprimer une adresse de livraison."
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
    Response deleteDeliveryAddress(
            @Schema(description = "Id de l'adresse de livraison à mettre à jour.", required = true)
            @PathParam("id") String addressId);
}

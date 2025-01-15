package com.neiba.tech.core.features.client;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.IllustrationRequest;
import com.neiba.tech.data.request.client.ClientProfileRequest;
import com.neiba.tech.data.request.client.DefinePasswordRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.jboss.resteasy.reactive.RestQuery;

public interface IShopClientProfileFeature {

    @Path("notifications")
    @GET
    @Operation(summary = "Récupère les notifications d'un utilisateur.",
            description = "Permet à un client de récupérer ses notifications."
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
    Response getNotifications(
            @RestQuery("limit") Integer limit,
            @RestQuery("page") Integer page,
            @RestQuery("filter") String filter,
            @RestQuery("orderBy") String orderBy,
            @RestQuery("orderType") String orderType
    );
    @Path("")
    @GET
    @Operation(summary = "Récupère le profil d'un utilisateur.",
            description = "Permet à un client de récupérer son profil."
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
    Response getProfile();

    @Path("")
    @PUT
    @Operation(summary = "Mise à jour du profil d'un utilisateur.",
            description = "Permet à un client de mettre à jour son profil."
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
    Response updateProfile(ClientProfileRequest body);

    // define password
    @Path("/define-password")
    @POST
    @Operation(summary = "Définir le mot de passe d'un utilisateur.",
            description = "Permet à un client de définir son mot de passe."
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
    Response definePassword(DefinePasswordRequest password);


    @Path("upload-avatar/{id}")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(
            summary = "Upload avatar",
            description = "Permet a un client de mettre à jour son avatar"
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
    Response uploadIllustrator(IllustrationRequest body);

}

package com.neiba.tech.core.features.customer;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.customer.SendClientMessageRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;

public interface IShopCommunicationFeature {

    // send push
    @Path("send-push")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.MULTIPART_FORM_DATA)
    @Operation(summary = "Envoi de message à un client.",
            description = "Permet à un marchant d'envoyer un push vers ses clients.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response sendClientMessage(SendClientMessageRequest body, @HeaderParam("host") String host);

}

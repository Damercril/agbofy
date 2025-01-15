package com.neiba.tech.core.features.shop;

import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.request.shop.CustomerRegistrationRequest;
import com.neiba.tech.data.request.shop.ShopCreationRequest;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;

public interface INewCustomerManageFeature {

    // creation de compte
    @Path("customer-registration")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Inscription d'un client.",
            description = "Permet à un nouveau marchant de créer son compte et de créer sa première boutique.")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    Response customerRegistration(CustomerRegistrationRequest body);


}

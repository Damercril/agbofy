package com.neiba.tech.data.request.customer;

import jakarta.validation.constraints.NotNull;
import org.eclipse.microprofile.openapi.annotations.media.Schema;

public class RequestChangePasswordRequest {

    @NotNull
    @Schema(description = "Contact ou adresse mail", example = "")
    public String login;

}

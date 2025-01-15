package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

public class ConfirmationRequest {
    @NotNull
    public String token;
    @NotNull
    public String password;
}

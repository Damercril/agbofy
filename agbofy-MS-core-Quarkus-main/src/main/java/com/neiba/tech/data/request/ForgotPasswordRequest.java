package com.neiba.tech.data.request;


import jakarta.validation.constraints.NotNull;

public class ForgotPasswordRequest {
    @NotNull
    public String email;
}

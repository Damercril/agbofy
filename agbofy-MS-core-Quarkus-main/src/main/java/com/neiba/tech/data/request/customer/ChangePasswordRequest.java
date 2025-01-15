package com.neiba.tech.data.request.customer;

import jakarta.validation.constraints.NotNull;

public class ChangePasswordRequest {
    @NotNull
    public String password;

    @NotNull
    public String passwordConfirmation;
}

package com.neiba.tech.data.request.customer;

import jakarta.validation.constraints.NotNull;

public class ChangePasswordCodeRequest {
    @NotNull
    public String login;
    @NotNull
    public String code;
    @NotNull
    public String password;

    @NotNull
    public String passwordConfirmation;
}

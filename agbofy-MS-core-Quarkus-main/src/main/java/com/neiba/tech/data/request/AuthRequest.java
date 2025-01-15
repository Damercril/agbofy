package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

public class AuthRequest {
    @NotNull
    public String login;
    @NotNull
    public String password;

    public Boolean rememberMe;

}

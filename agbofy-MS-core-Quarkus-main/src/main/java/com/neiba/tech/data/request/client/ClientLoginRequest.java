package com.neiba.tech.data.request.client;

import jakarta.validation.constraints.NotNull;

public class ClientLoginRequest {
    @NotNull
    public String login;
    @NotNull
    public String password;
}

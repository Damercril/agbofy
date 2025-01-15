package com.neiba.tech.data.request.client;

import jakarta.validation.constraints.NotNull;

public class ClientRegistrationRequest {

    public String firstName;
    public String lastName;
    public String email;
    @NotNull
    public String phone;
    @NotNull
    public String password;
}

package com.neiba.tech.data.request.customer;

import jakarta.validation.constraints.NotNull;

public class CustomerPasswordDefineRequest {

    @NotNull
    public String password;

    @NotNull
    public String confirmPassword;
}

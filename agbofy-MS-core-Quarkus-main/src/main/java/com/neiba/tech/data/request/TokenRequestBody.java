package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

public class TokenRequestBody {
    @NotNull
    public String token;
}

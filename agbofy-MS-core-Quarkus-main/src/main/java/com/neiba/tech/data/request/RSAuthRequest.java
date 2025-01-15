package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

public class RSAuthRequest {
    @NotNull
    public String email;
    @NotNull
    public String accessToken;
}

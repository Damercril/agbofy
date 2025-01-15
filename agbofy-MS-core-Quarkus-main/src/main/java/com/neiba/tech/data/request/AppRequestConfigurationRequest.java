package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

public class AppRequestConfigurationRequest {
    @NotNull
    public String subDomain;
    public String domaine;
}

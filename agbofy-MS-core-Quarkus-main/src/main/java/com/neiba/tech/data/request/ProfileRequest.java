package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

import java.util.List;

public class ProfileRequest {
    @NotNull
    public String name;
    @NotNull
    public String code;
    public String description;
    public Boolean onlyAdmin = false;
    @NotNull
    public List<String> permissions;
}

package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

public class CategoryRequest {

    @NotNull
    public String name;
    public String description;
    public String parentId;
}

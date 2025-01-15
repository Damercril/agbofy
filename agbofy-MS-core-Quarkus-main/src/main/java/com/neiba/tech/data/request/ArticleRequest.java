package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

public class ArticleRequest {
    @NotNull
    public String name;

    public String description;

    @NotNull
    public String category;

    public String[] otherCategories;
    @NotNull
    public Integer price;

    public Integer quantity;
}

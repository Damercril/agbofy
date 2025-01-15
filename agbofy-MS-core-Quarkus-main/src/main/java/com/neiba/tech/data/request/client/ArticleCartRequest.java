package com.neiba.tech.data.request.client;

import jakarta.validation.constraints.NotNull;

public class ArticleCartRequest {
    @NotNull
    public String articleId;
    @NotNull
    public Integer quantity;
}

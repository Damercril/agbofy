package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;
import org.jboss.resteasy.reactive.RestForm;
import org.jboss.resteasy.reactive.multipart.FileUpload;

public class ArticleFormRequest {
    @RestForm
    @NotNull
    public String name;

    @RestForm
    public String description;

    @RestForm
    @NotNull
    public String category;

    @RestForm
    public String[] otherCategories;

    @RestForm
    public Integer price;

    @RestForm
    public Integer quantity;

    @RestForm
    public FileUpload[] images;

}

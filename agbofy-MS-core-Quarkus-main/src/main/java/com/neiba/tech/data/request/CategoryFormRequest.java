package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;
import org.jboss.resteasy.reactive.RestForm;
import org.jboss.resteasy.reactive.multipart.FileUpload;

public class CategoryFormRequest {

    @RestForm
    @NotNull
    public String name;
    @RestForm
    public String description;
    @RestForm
    public FileUpload image;
}

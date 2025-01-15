package com.neiba.tech.data.request;


import jakarta.validation.constraints.NotEmpty;
import org.jboss.resteasy.reactive.RestForm;
import org.jboss.resteasy.reactive.multipart.FileUpload;

public class IllustrationRequest {
    @RestForm
    @NotEmpty
    public FileUpload image;
}

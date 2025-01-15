package com.neiba.tech.data.request.shop;

import org.jboss.resteasy.reactive.RestForm;
import org.jboss.resteasy.reactive.multipart.FileUpload;

public class PublishAppRequestBody {
    @RestForm
    public String comment;
    @RestForm
    public String description;
    @RestForm
    public String briefDescription;
    @RestForm
    public String title;

    @RestForm
    public FileUpload logo;
    @RestForm
    public FileUpload cover;

}

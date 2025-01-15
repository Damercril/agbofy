package com.neiba.tech.data.request.customer;

import com.neiba.tech.core.annotations.validators.ValidPhone;
import com.neiba.tech.data.enums.GENDER;
import com.neiba.tech.data.enums.USER_CATEGORY;
import jakarta.validation.constraints.NotNull;
import org.jboss.resteasy.reactive.RestForm;
import org.jboss.resteasy.reactive.multipart.FileUpload;

import java.util.List;

public class SendClientMessageRequest {

    @RestForm
    public FileUpload image;
    @RestForm
    @NotNull
    public USER_CATEGORY category;
    @RestForm
    @NotNull
    public String title;
    @RestForm
    @NotNull
    public String message;

}

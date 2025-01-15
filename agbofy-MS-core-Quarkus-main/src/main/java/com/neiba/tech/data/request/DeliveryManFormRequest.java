package com.neiba.tech.data.request;

import com.neiba.tech.core.annotations.validators.ValidPhone;
import com.neiba.tech.data.enums.GENDER;
import jakarta.validation.constraints.NotNull;
import org.jboss.resteasy.reactive.RestForm;
import org.jboss.resteasy.reactive.multipart.FileUpload;

public class DeliveryManFormRequest {

    @RestForm
    @NotNull
    public String lastName;
    @RestForm
    @NotNull
    public String firstName;
    @RestForm
    public String email;
    @RestForm
    public GENDER gender;
    @RestForm
    @NotNull
    @ValidPhone
    public String phone;
    @RestForm
    public FileUpload avatar;
    @RestForm
    public FileUpload[] identities;
}

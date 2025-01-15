package com.neiba.tech.data.request.deliveryman;

import com.neiba.tech.data.enums.GENDER;
import jakarta.validation.constraints.NotNull;
import org.jboss.resteasy.reactive.RestForm;
import org.jboss.resteasy.reactive.multipart.FileUpload;

public class ManProfileFormRequest {
    @RestForm
    @NotNull
    public String name;
    @RestForm
    public String firstName;

    @RestForm
    public String lastName;
    @RestForm
    public GENDER gender;

    @RestForm
    @NotNull
    public String email;

    @RestForm
    @NotNull
    public String phone;

    @RestForm
    public FileUpload avatar;
}

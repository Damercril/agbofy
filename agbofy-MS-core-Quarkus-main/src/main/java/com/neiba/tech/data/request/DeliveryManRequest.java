package com.neiba.tech.data.request;

import com.neiba.tech.core.annotations.validators.ValidPhone;
import com.neiba.tech.data.enums.GENDER;
import jakarta.validation.constraints.NotNull;

public class DeliveryManRequest {
    @NotNull
    public String lastName;
    @NotNull
    public String firstName;
    public String email;
    public GENDER gender;
    @NotNull
    @ValidPhone
    public String phone;
    @NotNull
    public Boolean online;
}

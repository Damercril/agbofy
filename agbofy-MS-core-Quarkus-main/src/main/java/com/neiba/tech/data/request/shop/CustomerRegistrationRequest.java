package com.neiba.tech.data.request.shop;

import com.neiba.tech.core.annotations.validators.ValidPhone;
import jakarta.validation.constraints.NotNull;

public class CustomerRegistrationRequest {
    @NotNull
    public String name;

    public String email;
    @NotNull
    public String password;
    @NotNull
    @ValidPhone
    public String phone;
    public String address;
    public String cityId;
    public String neighborhood;
    public String streetName;
    public String streetNumber;
    public String countryId;

    public ShopCreationRequest shop;
}

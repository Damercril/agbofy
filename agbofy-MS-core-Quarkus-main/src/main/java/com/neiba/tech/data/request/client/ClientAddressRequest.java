package com.neiba.tech.data.request.client;

import jakarta.validation.constraints.NotNull;

public class ClientAddressRequest {
    public String firstName;
    public String lastName;

    @NotNull
    public String phone;
    public String city;

    @NotNull
    public String address;
    public Double lon;
    public Double lat;
}

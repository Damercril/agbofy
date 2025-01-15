package com.neiba.tech.data.request.shop;

import jakarta.validation.constraints.NotNull;

import java.time.LocalDate;

public class AssignToDeliveryManRequest {
    @NotNull
    public String deliveryManId;
    public LocalDate deliveryDate;
}

package com.neiba.tech.data.request.shop;

import com.neiba.tech.data.enums.ORDER_STATUS;
import jakarta.validation.constraints.NotNull;

import java.time.LocalDate;

public class ChangeOrderStatusRequest {

    @NotNull
    public ORDER_STATUS status;

    public Integer deliveryFee;
    public String reason;
    public LocalDate deliveryDate;
}

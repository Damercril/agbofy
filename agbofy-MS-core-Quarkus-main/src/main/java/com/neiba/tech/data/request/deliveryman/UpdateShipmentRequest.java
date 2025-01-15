package com.neiba.tech.data.request.deliveryman;

import com.neiba.tech.data.enums.ORDER_STATUS;
import jakarta.validation.constraints.NotNull;

public class UpdateShipmentRequest {
    @NotNull
    public String orderId;
    public String comment;
    public String otp;
    @NotNull
    public ORDER_STATUS status;
}

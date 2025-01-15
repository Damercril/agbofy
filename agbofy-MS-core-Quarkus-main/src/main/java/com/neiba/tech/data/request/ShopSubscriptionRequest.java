package com.neiba.tech.data.request;

import jakarta.validation.constraints.NotNull;

public class ShopSubscriptionRequest {
    @NotNull
    public String offerId;

    @NotNull
    public String shopId;
}

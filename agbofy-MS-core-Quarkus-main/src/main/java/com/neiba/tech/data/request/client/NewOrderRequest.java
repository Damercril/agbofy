package com.neiba.tech.data.request.client;

import com.neiba.tech.data.enums.PAYMENT_METHOD;
import jakarta.validation.constraints.NotNull;

import java.util.List;

public class NewOrderRequest {
    @NotNull
    public PAYMENT_METHOD paymentMethode;
    @NotNull
    public ClientAddressRequest address;
    @NotNull
    public List<ArticleCartRequest> articles;

    public String couponCode;

    // ask create account if not existed
    public Boolean createAccount;
}

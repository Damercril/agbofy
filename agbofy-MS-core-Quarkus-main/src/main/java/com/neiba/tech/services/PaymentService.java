package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Payment;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class PaymentService extends BaseCrudService<Payment> {

    public PaymentService() {
        super(Payment.class);
    }
}
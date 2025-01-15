package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.PaymentStatusState;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class PaymentStatusStateService extends BaseCrudService<PaymentStatusState> {

    public PaymentStatusStateService() {
        super(PaymentStatusState.class);
    }
}
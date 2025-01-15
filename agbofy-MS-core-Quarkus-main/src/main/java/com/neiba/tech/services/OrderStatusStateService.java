package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.OrderStatusState;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class OrderStatusStateService extends BaseCrudService<OrderStatusState> {

    public OrderStatusStateService() {
        super(OrderStatusState.class);
    }
}
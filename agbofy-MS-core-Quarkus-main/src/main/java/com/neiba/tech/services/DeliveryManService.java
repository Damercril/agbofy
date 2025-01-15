package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.models.DeliveryMan;
import com.rethinkdb.gen.ast.Filter;
import com.rethinkdb.gen.ast.ReqlExpr;
import com.rethinkdb.net.Connection;
import com.rethinkdb.net.Result;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class DeliveryManService extends BaseCrudService<DeliveryMan> {

    public DeliveryManService() {
        super(DeliveryMan.class);
    }


 }
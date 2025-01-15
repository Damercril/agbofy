package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Abuse;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class AbuseService extends BaseCrudService<Abuse> {

    public AbuseService() {
        super(Abuse.class);
    }
}
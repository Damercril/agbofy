package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Locality;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class LocalityService extends BaseCrudService<Locality> {

    public LocalityService() {
        super(Locality.class);
    }
}
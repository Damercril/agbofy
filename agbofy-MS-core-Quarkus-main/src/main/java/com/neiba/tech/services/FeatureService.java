package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Feature;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class FeatureService extends BaseCrudService<Feature> {

    public FeatureService() {
        super(Feature.class);
    }
}
package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Configuration;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class ConfigurationService extends BaseCrudService<Configuration> {

    public ConfigurationService() {
        super(Configuration.class);
    }
}
package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.AbuseCategory;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class AbuseCategoryService extends BaseCrudService<AbuseCategory> {

    public AbuseCategoryService() {
        super(AbuseCategory.class);
    }
}
package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.OfferType;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class OfferTypeService extends BaseCrudService<OfferType> {

    public OfferTypeService() {
        super(OfferType.class);
    }
}
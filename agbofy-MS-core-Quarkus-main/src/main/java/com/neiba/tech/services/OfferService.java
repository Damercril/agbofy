package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Offer;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class OfferService extends BaseCrudService<Offer> {

    public OfferService() {
        super(Offer.class);
    }
}
package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.PublishAppRequest;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class PublishAppRequestService extends BaseCrudService<PublishAppRequest> {

    public PublishAppRequestService() {
        super(PublishAppRequest.class);
    }
}
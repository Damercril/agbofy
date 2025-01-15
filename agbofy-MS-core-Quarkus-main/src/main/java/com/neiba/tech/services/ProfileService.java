package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.security.Profile;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class ProfileService extends BaseCrudService<Profile> {

    public ProfileService() {
        super(Profile.class);
    }

}

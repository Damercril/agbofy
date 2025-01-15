package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.UserAdmin;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class UserAdminService extends BaseCrudService<UserAdmin> {


    public UserAdminService() {
        super(UserAdmin.class);
    }

}

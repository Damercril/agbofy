package com.neiba.tech.services;


import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.security.Permission;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class PermissionService extends BaseCrudService<Permission> {


    public PermissionService() {
        super(Permission.class);
    }

}

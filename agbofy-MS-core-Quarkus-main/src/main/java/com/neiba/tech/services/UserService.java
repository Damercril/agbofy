package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.User;
import jakarta.enterprise.context.ApplicationScoped;


@ApplicationScoped
public class UserService extends BaseCrudService<User> {

    public UserService() {
        super(User.class);
    }
}
package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Client;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class ClientService extends BaseCrudService<Client> {

    public ClientService() {
        super(Client.class);
    }
}
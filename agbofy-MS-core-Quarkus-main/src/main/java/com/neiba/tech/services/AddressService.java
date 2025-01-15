package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Address;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class AddressService extends BaseCrudService<Address> {

    public AddressService() {
        super(Address.class);
    }
}
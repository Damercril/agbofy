package com.neiba.tech.services;

import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.Person;
import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class PersonService extends BaseCrudService<Person> {

    public PersonService() {
        super(Person.class);
    }
}
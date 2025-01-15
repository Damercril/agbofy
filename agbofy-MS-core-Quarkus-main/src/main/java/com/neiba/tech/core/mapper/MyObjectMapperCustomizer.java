package com.neiba.tech.core.mapper;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ser.impl.SimpleFilterProvider;
import io.quarkus.jackson.ObjectMapperCustomizer;
import jakarta.inject.Singleton;

@Singleton
public class MyObjectMapperCustomizer implements ObjectMapperCustomizer {
    @Override
    public void customize(ObjectMapper objectMapper) {
        // Enregistrez le filtre
        objectMapper.setFilterProvider(new SimpleFilterProvider().setDefaultFilter(new IgnorePropertyFilter()));
    }
}

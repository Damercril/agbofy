package com.neiba.tech.core.mapper;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.ser.impl.SimpleFilterProvider;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import jakarta.annotation.PostConstruct;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.ws.rs.ext.ContextResolver;
import jakarta.ws.rs.ext.Provider;

import java.text.DateFormat;
import java.text.SimpleDateFormat;

@Provider
@ApplicationScoped
public class ObjectMapperResolver implements ContextResolver<ObjectMapper> {

    private final ObjectMapper objectMapper = new ObjectMapper();

    @PostConstruct
    void initialize() {
        System.out.println("ObjectMapperResolver.initialize");
        DateFormat df = new SimpleDateFormat("yyyy-MM-dd HH:mm a z");
        objectMapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        objectMapper.configure(DeserializationFeature.FAIL_ON_IGNORED_PROPERTIES, false);
        objectMapper.setFilterProvider(new SimpleFilterProvider().addFilter("IgnorePropertyFilter", new IgnorePropertyFilter()));

        objectMapper.registerModule(new JavaTimeModule());
        objectMapper.setDateFormat(df);

        objectMapper.setFilterProvider(new SimpleFilterProvider().setDefaultFilter(new IgnorePropertyFilter()));
    }

    @Override
    public ObjectMapper getContext(Class<?> type) {
        return objectMapper;
    }
}
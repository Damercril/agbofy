package com.neiba.tech.core.mapper;

import com.fasterxml.jackson.databind.ser.BeanPropertyWriter;
import com.fasterxml.jackson.databind.ser.PropertyWriter;
import com.fasterxml.jackson.databind.ser.impl.SimpleBeanPropertyFilter;

import static org.apache.commons.lang3.ArrayUtils.contains;

public class IgnorePropertyFilter extends SimpleBeanPropertyFilter {
    @Override
    protected boolean include(BeanPropertyWriter writer) {
        return shouldSerialize(writer.getName());
    }

    @Override
    protected boolean include(PropertyWriter writer) {
        return shouldSerialize(writer.getName());
    }


    private boolean shouldSerialize(String propertyName) {
        // Ici, spécifiez les champs à ignorer
        // Exemple : return !"champASupprimer".equals(propertyName);
        // Vous pouvez aussi ajouter une logique plus complexe si nécessaire
        String[] fieldsToIgnore = { };
        //String[] fieldsToIgnore = {"password", "passwordHash", "passwordSalt", "passwordHashed", "passwordHashSalted", "passwordHashSaltedHashed", "passwordHashSaltedHashedSalted", "dataRepresentation"};
        return !contains(fieldsToIgnore, propertyName);
    }
}

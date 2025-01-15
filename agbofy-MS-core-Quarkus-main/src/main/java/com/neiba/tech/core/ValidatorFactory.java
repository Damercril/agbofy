package com.neiba.tech.core;

import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

public class ValidatorFactory<A> {
    private final Validator validator;

    public ValidatorFactory(Validator validator) {
        this.validator = validator;
    }


    public Map<String, Set> validateModel(A body) {
        Map<String, Set> vs = new HashMap<>();
        Set<ConstraintViolation<A>> violations = validator.validate(body);
        if (!violations.isEmpty()) {
            for (ConstraintViolation<A> constraint :
                    violations) {
                String key = constraint.getPropertyPath().toString();
                Set cs = new HashSet<>();
                if (vs.containsKey(key)) {
                    cs = vs.get(key);
                }
                cs.add(constraint.getMessage());
                vs.put(constraint.getPropertyPath().toString(), cs);
            }
        }
        return vs;
    }

}

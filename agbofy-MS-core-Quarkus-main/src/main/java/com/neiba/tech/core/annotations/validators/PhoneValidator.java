package com.neiba.tech.core.annotations.validators;


import com.google.i18n.phonenumbers.NumberParseException;
import com.google.i18n.phonenumbers.PhoneNumberUtil;
import com.google.i18n.phonenumbers.Phonenumber;
import jakarta.validation.ConstraintValidator;
import jakarta.validation.ConstraintValidatorContext;

public class PhoneValidator implements ConstraintValidator<ValidPhone, String> {
    PhoneNumberUtil phoneUtil;

    @Override
    public void initialize(ValidPhone constraintAnnotation) {
        phoneUtil = PhoneNumberUtil.getInstance();
    }

    @Override
    public boolean isValid(String phoneField, ConstraintValidatorContext context) {
        if (phoneField == null) {
            // Consider null as invalid. Use @NotNull for null checks.
            return true;
        }
        try {
            Phonenumber.PhoneNumber phoneNumber = phoneUtil.parse(phoneField, "CI");

        } catch (NumberParseException e) {
            return false;
        }
        // Replace with your phone number validation logic
        return true;
    }
}

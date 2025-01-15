package com.neiba.tech.core.commons;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class PhoneUtilities {


    public static String normalizePhone(String phone, String countryCode) {

        if (phone == null || phone.isEmpty())
            return phone;


        String normalizedNumber = phone.replaceAll("[^0-9]", "");

        // Expression régulière pour la validation
        String regex = "(" + "\\+33" + "[1-9][0-9]{8}" + ")"
                + "|(" + "\\+32" + "[0-9]{8}" + ")"
                + "|(" + "\\+32" + "[4][0-9]{8}" + ")"
                + "|(" + "\\+352" + "[0-9]{6,10}" + ")"
                + "|(" + "\\+351" + "[0-9]{9}" + ")"
                + "|(" + "\\+34" + "9[0-9]{8}" + ")"
                + "|(" + "\\+34" + "6[0-9]{8}" + ")"
                + "|(" + "\\+49" + "[0-9]{10,11}" + ")"
                + "|(" + "\\+39" + "[0-9]{10}" + ")"
                + "|(" + "\\+31" + "[0-9]{9}" + ")"
                + "|(" + "\\+377" + "[0-9]{5}" + ")";

        Pattern pattern = Pattern.compile(regex);
        Matcher matcher = pattern.matcher("+" + normalizedNumber);

        // Si le numéro est déjà valide
        if (matcher.matches()) {
            return "+" + normalizedNumber;
        }

        // Ajouter l'indicatif en fonction du code du pays
        if ("FR".equals(countryCode) && (normalizedNumber.startsWith("06") || normalizedNumber.startsWith("07"))) {
            normalizedNumber = "+33" + normalizedNumber.substring(1);
        }
        // Vérifier à nouveau si le numéro est valide
        matcher = pattern.matcher(normalizedNumber);
        if (matcher.matches()) {
            return normalizedNumber;
        }
        // Si le numéro ne correspond à aucun format valide
        return phone;
    }
}

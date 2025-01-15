package com.neiba.tech.data;


import com.neiba.tech.data.enums.LANGUAGE;

import java.util.HashMap;

/**
 * name: LocalizedString (Nom de l'attribut)
 * values : Map<String,LocalizedString> (Valeurs possible des attributs)
 */
public class LocalizedString extends HashMap<String, String> {

    public LocalizedString() {
    }


    public LocalizedString(String language, String value) {
        this.put(language, value);
    }


    public String getDefault() {
        return this.get(LANGUAGE.FR);
    }
}

package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.rethinkdb.model.MapObject;

/**
 * ### Feature: BaseEntity
 * *[i] (SYSTEM)** Options disponible dans l'applications
 * <p>
 * name: LocalizedString (Nom de l'offre)
 * code : Hex (Reference de l'option dans le code)
 * description: LocalizedString (La description de l'option)
 */
@RethinkTable(tableName = "features")
public class Feature extends BaseEntityModel {

    public static String MANAGE_CATALOG = "0x4D414E4147455F43415445474F52594553";
    public static String MANAGE_ORDERS = "0x4D414E4147455F4F5244455253";
    public static String MANAGE_MULTI_SHOP = "0x4D414E4147455F4D554C54495F53484F50";
    public static String MANAGE_MULTI_DELIVERY_MAN = "0x4D414E4147455F4D554C54495F44454C495652595F4D414E";
    public static String MANAGE_CATEGORIES = "0x4D414E4147455F43415445474F52594553";
    public static String   MANAGE_OPEN_HOURS = "0x4D414E4147455F4F50454E5F485F4F555253";
    public static String COMPILE_MOBILE_APP = "0x4D4F42494C455F415050";
    public static String MANAGE_DELIVERY_ZONES = "0x4D414E4147455F44454C495652595F5A4F4E4553";
    public static String DEPLOY_NEW_DOMAIN_NAME = "0x4445504C4F595F4E45575F444F4D41494E5F4E414D45";
    public static String CUSTOMIZE_MOBILE_APP = "0x434F5354554D495A455F4D4F42494C455F415050";

    private String code;
    private LocalizedString name;
    private LocalizedString description;

    // all getters and setters and constructors

    public Feature() {
    }

    public Feature(String code, LocalizedString name, LocalizedString description) {
        this.code = code;
        this.name = name;
        this.description = description;
    }


    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public LocalizedString getName() {
        return name;
    }

    public void setName(LocalizedString name) {
        this.name = name;
    }

    public LocalizedString getDescription() {
        return description;
    }

    public void setDescription(LocalizedString description) {
        this.description = description;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("code", code)
                .with("name", name)
                .with("description", description);
    }


}

package com.neiba.tech.data.models;

import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.rethinkdb.model.MapObject;

@RethinkTable(tableName = "offer_types")
public class OfferType extends BaseEntityModel {

    public static String OFFER_TIME_LIMITED = "0x4F464645525F54494D455F4C494D49544544";
    public static String OFFER_NUMBER_OF_USE = "0x4F464645525F4E554D4245525F4F465F555345";
    private String code;
    private LocalizedString name;
    private LocalizedString description;

    // all getters and setters and constructors

    public OfferType() {
    }

    public OfferType(String code, LocalizedString name, LocalizedString description) {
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

package com.neiba.tech.data.models.security;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.FilterField;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.models.BaseEntityModel;
import com.rethinkdb.model.MapObject;

@RethinkTable(tableName = "permissions", dropDownFieldsName = {"name", "code"})
public class Permission extends BaseEntityModel {

    @FilterField
    private String name;
    @FilterField
    private String code;
    @FilterField
    private String description;

    public Permission() {
        super();
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    @Override
    public String toString() {
        return "Permission{" +
                "name='" + name + '\'' +
                ", code='" + code + '\'' +
                '}';
    }


    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("name", name)
                .with("code", code)
                .with("description", description);
    }
}

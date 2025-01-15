package com.neiba.tech.data.models.security;


import com.neiba.tech.core.annotations.FilterField;
import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.models.BaseEntityModel;
import com.rethinkdb.model.MapObject;

import java.util.List;

@RethinkTable(tableName = "profiles", dropDownFieldsName = {"name", "code"})
public class Profile extends BaseEntityModel {

    @FilterField
    private String name;
    @FilterField
    private String code;
    @FilterField
    private String description;
    private List<String> permissionsIds;

    @ReqlMultipleJoin(joinColumn = "permissionsIds", joinEntity = Permission.class)
    private List<Permission> permissions;

    public Profile() {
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

    public List<String> getPermissionsIds() {
        return permissionsIds;
    }

    public void setPermissionsIds(List<String> permissionsIds) {
        this.permissionsIds = permissionsIds;
    }

    public List<Permission> getPermissions() {
        return permissions;
    }

    public void setPermissions(List<Permission> permissions) {
        this.permissions = permissions;
    }

    @Override
    public String toString() {
        return "Profile{" +
                "name='" + name + '\'' +
                ", code='" + code + '\'' +
                ", description='" + description + '\'' +
                ", permissionsIds=" + permissionsIds +
                ", permissions=" + permissions +
                '}';
    }


    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("name", name)
                .with("code", code)
                .with("description", description)
                .with("permissionsIds", permissionsIds);
    }
}

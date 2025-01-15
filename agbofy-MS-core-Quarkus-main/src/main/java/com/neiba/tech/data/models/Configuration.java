package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.enums.CONFIG_TYPE;
import com.rethinkdb.model.MapObject;

import java.util.Objects;

@RethinkTable(tableName = "configurations")
public class Configuration extends BaseEntityModel {

    private String name;
    private String label;
    private String value;
    private String category;
    private CONFIG_TYPE type;
    private Boolean editable;
    private Boolean mobileSupport;

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getValue() {
        return value;
    }

    public void setValue(String value) {
        this.value = value;
    }

    public CONFIG_TYPE getType() {
        return type;
    }

    public void setType(CONFIG_TYPE type) {
        this.type = type;
    }

    public Boolean getEditable() {
        return editable;
    }

    public void setEditable(Boolean editable) {
        this.editable = editable;
    }

    public Boolean getMobileSupport() {
        return mobileSupport;
    }

    public void setMobileSupport(Boolean mobileSupport) {
        this.mobileSupport = mobileSupport;
    }

    public String getLabel() {
        return label;
    }

    public void setLabel(String label) {
        this.label = label;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        if (!super.equals(o)) return false;
        Configuration that = (Configuration) o;
        return Objects.equals(name, that.name) && Objects.equals(label, that.label) && Objects.equals(value, that.value) && Objects.equals(category, that.category) && type == that.type && Objects.equals(editable, that.editable) && Objects.equals(mobileSupport, that.mobileSupport);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), name, label, value, category, type, editable, mobileSupport);
    }

    @Override
    public String toString() {
        return "Configuration{" +
                "name='" + name + '\'' +
                ", value='" + value + '\'' +
                ", type=" + type +
                ", editable=" + editable +
                ", label=" + label +
                ", category=" + category +
                ", mobileSupport=" + mobileSupport +
                '}';
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("name", name)
                .with("value", value)
                .with("type", type)
                .with("editable", editable)
                .with("label", label)
                .with("category", category)
                .with("mobileSupport", mobileSupport);
    }
}

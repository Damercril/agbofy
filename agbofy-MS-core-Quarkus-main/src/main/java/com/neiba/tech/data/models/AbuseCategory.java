package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.rethinkdb.model.MapObject;

import java.util.List;

@RethinkTable(tableName = "abuse_categories")
public class AbuseCategory extends BaseEntityModel {
    private String name;
    private String parentId; // ID de la catégorie parente d'abus
    private List<String> categoriesIds; // Liste des IDs des catégories d'abus enfants

    // Relations
    @ReqlSingleJoin(joinColumn = "parentId")
    private AbuseCategory parent;

    @ReqlMultipleJoin(joinColumn = "categoriesIds", joinEntity = AbuseCategory.class)
    private List<AbuseCategory> categories;

    // Getters et Setters
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getParentId() {
        return parentId;
    }

    public void setParentId(String parentId) {
        this.parentId = parentId;
    }

    public List<String> getCategoriesIds() {
        return categoriesIds;
    }

    public void setCategoriesIds(List<String> categoriesIds) {
        this.categoriesIds = categoriesIds;
    }

    public AbuseCategory getParent() {
        return parent;
    }

    public void setParent(AbuseCategory parent) {
        this.parent = parent;
    }

    public List<AbuseCategory> getCategories() {
        return categories;
    }

    public void setCategories(List<AbuseCategory> categories) {
        this.categories = categories;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("name", name)
                .with("parentId", parentId)
                .with("categoriesIds", categoriesIds);
    }

    // Optionnel : Redéfinir toString, hashCode, equals selon les besoins
}

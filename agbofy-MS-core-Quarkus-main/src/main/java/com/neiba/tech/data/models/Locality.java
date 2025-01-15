package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.rethinkdb.model.MapObject;

import java.util.List;

@RethinkTable(tableName = "localities")
public class Locality extends BaseEntityModel {
    private String name;
    private String parentId; // ID de la localité parente
    private List<String> localitiesIds; // Liste des IDs des localités enfants

    @ReqlSingleJoin(joinColumn = "parentId")
    private Locality parent;

    @ReqlMultipleJoin(joinColumn = "localitiesIds", joinEntity = Locality.class)
    private List<Locality> localities;

    // Getters et setters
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

    public List<String> getLocalitiesIds() {
        return localitiesIds;
    }

    public void setLocalitiesIds(List<String> localitiesIds) {
        this.localitiesIds = localitiesIds;
    }

    public Locality getParent() {
        return parent;
    }

    public void setParent(Locality parent) {
        this.parent = parent;
    }

    public List<Locality> getLocalities() {
        return localities;
    }

    public void setLocalities(List<Locality> localities) {
        this.localities = localities;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("name", name)
                .with("parentId", parentId)
                .with("localitiesIds", localitiesIds);
    }

    // Optionnel : Redéfinir toString, hashCode, equals selon les besoins
}

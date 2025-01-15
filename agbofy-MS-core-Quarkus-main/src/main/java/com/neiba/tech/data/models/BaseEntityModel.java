package com.neiba.tech.data.models;


import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.RethinkIndex;
import com.rethinkdb.model.MapObject;

import java.io.Serializable;
import java.time.OffsetDateTime;
import java.util.Objects;

import static com.rethinkdb.RethinkDB.r;


public abstract class BaseEntityModel implements Serializable {

    @RethinkIndex(fieldName = "createdAt")
    private OffsetDateTime createdAt = OffsetDateTime.now();
    private Boolean deleted = false;

    private OffsetDateTime deletedAt;
    @RethinkIndex(fieldName = "id")
    private String id;
    private Boolean isActive = true;
    //@JsonIgnore

    //@DateTimeFormat
    //@JsonFormat(pattern = "yyyy-MM-dd'T'HH:mm:ss.SSSZ")
    private OffsetDateTime lastUpdated;


    public OffsetDateTime getCreatedAt() {
        return createdAt;
    }

    public BaseEntityModel() {
    }

    public void setCreatedAt(OffsetDateTime createdAt) {
        this.createdAt = createdAt;
    }

    public Boolean getDeleted() {
        return deleted;
    }

    public void setDeleted(Boolean deleted) {
        this.deleted = deleted;
    }

    public OffsetDateTime getDeletedAt() {
        return deletedAt;
    }

    public void setDeletedAt(OffsetDateTime deletedAt) {
        this.deletedAt = deletedAt;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public Boolean getIsActive() {
        return isActive;
    }

    public void setIsActive(Boolean active) {
        isActive = active;
    }

    public OffsetDateTime getLastUpdated() {
        return lastUpdated;
    }

    public void setLastUpdated(OffsetDateTime lastUpdated) {
        this.lastUpdated = lastUpdated;
    }


    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        BaseEntityModel that = (BaseEntityModel) o;
        return id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id);
    }

    @Override
    public String toString() {
        return "BaseEntityModel{" +
                "createdAt=" + createdAt +
                ", deleted=" + deleted +
                ", deletedAt=" + deletedAt +
                ", id='" + id + '\'' +
                ", isActive=" + isActive +
                ", lastUpdated=" + lastUpdated +
                '}';
    }

    @JsonIgnore
    public MapObject<Object, Object> getDataRepresentation() {
        return r.hashMap("isActive", isActive)
                .with("deleted", deleted)
                .with("lastUpdated", lastUpdated)
                .with("deletedAt", deletedAt);
    }

}

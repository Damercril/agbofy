package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.rethinkdb.model.MapObject;

/**
 * ### Abuse: UserInteraction
 * *[i]**  Report d'abus d'un utilisateur
 * <p>
 * abuse: @AbuseCategorie | Null (L'abus concerné)
 */
@RethinkTable(tableName = "abuses")
public class Abuse extends UserInteraction {
    private String abuseCategoryId;

    // Relations
    @ReqlSingleJoin(joinColumn = "abuseCategorieId")
    private AbuseCategory abuseCategory;

    public Abuse() {
    }

    public String getAbuseCategoryId() {
        return abuseCategoryId;
    }

    public void setAbuseCategoryId(String abuseCategoryId) {
        this.abuseCategoryId = abuseCategoryId;
    }

    public AbuseCategory getAbuseCategory() {
        return abuseCategory;
    }

    public void setAbuseCategory(AbuseCategory abuseCategory) {
        this.abuseCategory = abuseCategory;
    }

    @Override
    public String toString() {
        return "Abuse{" +
                "abuseCategoryId='" + abuseCategoryId + '\'' +
                ", abuseCategory=" + abuseCategory +
                '}';
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("abuseCategoryId", abuseCategoryId)
                .with("abuseCategory", abuseCategory);
    }
}
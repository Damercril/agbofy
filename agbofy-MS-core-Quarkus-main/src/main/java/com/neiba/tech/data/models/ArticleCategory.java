package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.rethinkdb.model.MapObject;


@RethinkTable(tableName = "article_categories", singleMediaField = "image")
public class ArticleCategory extends BaseEntityModel {
    private String shopId;
    private LocalizedString name;
    // description
    private LocalizedString description;

    // Parent
    private String parentId;
    private String image;

    // Relations

    @ReqlSingleJoin(joinColumn = "parentId")
    private ArticleCategory parent;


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

    public String getParentId() {
        return parentId;
    }

    public void setParentId(String parentId) {
        this.parentId = parentId;
    }

    public ArticleCategory getParent() {
        return parent;
    }

    public void setParent(ArticleCategory parent) {
        this.parent = parent;
    }

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shopId) {
        this.shopId = shopId;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("shopId", shopId)
                .with("name", name)
                .with("description", description)
                .with("image", image)
                .with("parentId", parentId);
    }
}

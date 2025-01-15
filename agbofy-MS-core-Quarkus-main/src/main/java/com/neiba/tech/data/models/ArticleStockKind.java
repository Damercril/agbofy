package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.enums.STOCK_OPERATION;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;

@RethinkTable(tableName = "article_stock_kinds")
public class ArticleStockKind extends BaseEntityModel {
    private OffsetDateTime date;
    private Integer quantityBefore;
    private Integer quantityArticleBefore;
    private Integer quantityAfter;
    private Integer quantityAfterArticle;
    private Integer quantity;
    private STOCK_OPERATION operation;

    // Relations
    @ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;

    @ReqlSingleJoin(joinColumn = "articleId")
    private Article article;


    public OffsetDateTime getDate() {
        return date;
    }

    public void setDate(OffsetDateTime date) {
        this.date = date;
    }

    public Integer getQuantityBefore() {
        return quantityBefore;
    }

    public void setQuantityBefore(Integer quantityBefore) {
        this.quantityBefore = quantityBefore;
    }

    public Integer getQuantityArticleBefore() {
        return quantityArticleBefore;
    }

    public void setQuantityArticleBefore(Integer quantityArticleBefore) {
        this.quantityArticleBefore = quantityArticleBefore;
    }

    public Integer getQuantityAfter() {
        return quantityAfter;
    }

    public void setQuantityAfter(Integer quantityAfter) {
        this.quantityAfter = quantityAfter;
    }

    public Integer getQuantityAfterArticle() {
        return quantityAfterArticle;
    }

    public void setQuantityAfterArticle(Integer quantityAfterArticle) {
        this.quantityAfterArticle = quantityAfterArticle;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public STOCK_OPERATION getOperation() {
        return operation;
    }

    public void setOperation(STOCK_OPERATION operation) {
        this.operation = operation;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    public Article getArticle() {
        return article;
    }

    public void setArticle(Article article) {
        this.article = article;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("date", date)
                .with("quantityBefore", quantityBefore)
                .with("quantityArticleBefore", quantityArticleBefore)
                .with("quantityAfter", quantityAfter)
                .with("quantityAfterArticle", quantityAfterArticle)
                .with("quantity", quantity)
                .with("operation", operation);
    }

    // Optionnel : Redéfinir toString, hashCode, equals selon les besoins
}

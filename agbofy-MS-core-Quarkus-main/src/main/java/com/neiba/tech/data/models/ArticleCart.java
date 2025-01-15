package com.neiba.tech.data.models;

import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.rethinkdb.model.MapObject;

import java.util.List;
import java.util.Objects;

@RethinkTable(tableName = "article_carts")
public class ArticleCart extends BaseEntityModel {

    private String articleId;
    private Integer quantity;
    private Integer price;
    private Integer totalPrice;
    private LocalizedString articleName;
    private List<String> articleImage;

    public String getArticleId() {
        return articleId;
    }

    public void setArticleId(String articleId) {
        this.articleId = articleId;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Integer getPrice() {
        return price;
    }

    public void setPrice(Integer price) {
        this.price = price;
    }

    public LocalizedString getArticleName() {
        return articleName;
    }

    public void setArticleName(LocalizedString articleName) {
        this.articleName = articleName;
    }

    public List<String> getArticleImage() {
        return articleImage;
    }

    public void setArticleImage(List<String> articleImage) {
        this.articleImage = articleImage;
    }

    public Integer getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(Integer totalPrice) {
        this.totalPrice = totalPrice;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        if (!super.equals(o)) return false;
        ArticleCart that = (ArticleCart) o;
        return Objects.equals(articleId, that.articleId) && Objects.equals(quantity, that.quantity) && Objects.equals(price, that.price) && Objects.equals(articleName, that.articleName) && Objects.equals(articleImage, that.articleImage);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), articleId, quantity, price, articleName, articleImage);
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("articleId", articleId)
                .with("quantity", quantity)
                .with("price", price)
                .with("totalPrice", totalPrice)
                .with("articleName", articleName)
                .with("articleImage", articleImage);
    }
}

package com.neiba.tech.data.models;

import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.ArticleKind;
import com.neiba.tech.data.LocalizedString;
import com.rethinkdb.model.MapObject;

import java.util.List;
import java.util.Set;

/**
 * ### Article: BaseEntity
 * **[i]**  Représente un article d'une Boutique
 * <p>
 * name: LocalizedString (Nom de l'article)
 * description: LocalizedString (Description de l'article, contient du Markdown et du code liquidjs)
 * kinds: ArticleKind[] (Ne peut être vide)
 * stock: List<@ArticleStockKind>
 * notesAndComments: List<@NoteAndComment>
 * abuses: List<@Abuse>
 * shop: @Shop
 */

@RethinkTable(tableName = "articles", multiMediaFields = "images")
public class Article extends BaseEntityModel {
    private String shopId;
    private Integer quantity;
    private Integer price;
    private LocalizedString name;
    private LocalizedString description;
    private List<String> kindsIds;
    private List<String> stockIds;
    private List<String> notesAndCommentsIds;
    private List<String> abusesIds;
    private List<String> images;
    private String mainCategoryId;
    private Set<String> otherCategoryIds;

    // Relations
    @ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;
    @ReqlSingleJoin(joinColumn = "mainCategoryId")
    private ArticleCategory mainCategory;

    @ReqlMultipleJoin(joinColumn = "otherCategoryIds", joinEntity = ArticleCategory.class)
    private List<ArticleCategory> otherCategories;

   // @ReqlMultipleJoin(joinColumn = "kindsIds" , joinEntity = ArticleKind.class)
    private List<ArticleKind> kinds;

   // @ReqlMultipleJoin(joinColumn = "stockIds" , joinEntity = ArticleStockKind.class)
    private List<ArticleStockKind> stock;

   // @ReqlMultipleJoin(joinColumn = "notesAndCommentsIds" , joinEntity = NoteAndComment.class)
    private List<NoteAndComment> notesAndComments;

   // @ReqlMultipleJoin(joinColumn = "abusesIds" , joinEntity = Abuse.class)
    private List<Abuse> abuses;

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shopId) {
        this.shopId = shopId;
    }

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

    public List<String> getKindsIds() {
        return kindsIds;
    }

    public void setKindsIds(List<String> kindsIds) {
        this.kindsIds = kindsIds;
    }

    public List<String> getStockIds() {
        return stockIds;
    }

    public void setStockIds(List<String> stockIds) {
        this.stockIds = stockIds;
    }

    public List<String> getNotesAndCommentsIds() {
        return notesAndCommentsIds;
    }

    public void setNotesAndCommentsIds(List<String> notesAndCommentsIds) {
        this.notesAndCommentsIds = notesAndCommentsIds;
    }

    public List<String> getAbusesIds() {
        return abusesIds;
    }

    public void setAbusesIds(List<String> abusesIds) {
        this.abusesIds = abusesIds;
    }

    public String getMainCategoryId() {
        return mainCategoryId;
    }

    public void setMainCategoryId(String mainCategoryId) {
        this.mainCategoryId = mainCategoryId;
    }

    public Set<String> getOtherCategoryIds() {
        return otherCategoryIds;
    }

    public void setOtherCategoryIds(Set<String> otherCategoryIds) {
        this.otherCategoryIds = otherCategoryIds;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    public ArticleCategory getMainCategory() {
        return mainCategory;
    }

    public void setMainCategory(ArticleCategory mainCategory) {
        this.mainCategory = mainCategory;
    }

    public List<ArticleCategory> getOtherCategories() {
        return otherCategories;
    }

    public void setOtherCategories(List<ArticleCategory> otherCategories) {
        this.otherCategories = otherCategories;
    }

    public List<ArticleKind> getKinds() {
        return kinds;
    }

    public void setKinds(List<ArticleKind> kinds) {
        this.kinds = kinds;
    }

    public List<ArticleStockKind> getStock() {
        return stock;
    }

    public void setStock(List<ArticleStockKind> stock) {
        this.stock = stock;
    }

    public List<NoteAndComment> getNotesAndComments() {
        return notesAndComments;
    }

    public void setNotesAndComments(List<NoteAndComment> notesAndComments) {
        this.notesAndComments = notesAndComments;
    }

    public List<Abuse> getAbuses() {
        return abuses;
    }

    public void setAbuses(List<Abuse> abuses) {
        this.abuses = abuses;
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

    public List<String> getImages() {
        return images;
    }

    public void setImages(List<String> images) {
        this.images = images;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("shopId", shopId)
                .with("quantity", quantity)
                .with("price", price)
                .with("images", images)
                .with("name", name)
                .with("description", description)
                .with("kindsIds", kindsIds)
                .with("stockIds", stockIds)
                .with("notesAndCommentsIds", notesAndCommentsIds)
                .with("abusesIds", abusesIds)
                .with("mainCategoryId", mainCategoryId)
                .with("otherCategoryIds", otherCategoryIds);
    }
}
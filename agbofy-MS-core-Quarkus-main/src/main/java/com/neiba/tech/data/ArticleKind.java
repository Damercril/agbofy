package com.neiba.tech.data;


import java.io.Serializable;
import java.util.List;
import java.util.Objects;

/**
 * ### ArticleKind : Object
 * uuid : String (Idenfiant du kind)
 * images : String[] (Url du logo - 1024)
 * price : Price (Prix)
 * quantity : Integer (Quantité disponible à la vente)
 * selector : String[] (Constitué de la clé de l'attribut concatenée à la clé de la valeur séparé par un point `${#ArticleAttribute}.${ArticleAttribute.#value}`)
 */
public class ArticleKind implements Serializable {

    private String uuid;
    private List<String> imagesUrls;
    private Price price;
    private Integer quantity;
    private List<String> selector;

    public ArticleKind() {
    }

    public ArticleKind(String uuid, List<String> imagesUrls, Price price, Integer quantity, List<String> selector) {
        this.uuid = uuid;
        this.imagesUrls = imagesUrls;
        this.price = price;
        this.quantity = quantity;
        this.selector = selector;
    }

    public String getUuid() {
        return uuid;
    }

    public List<String> getImagesUrls() {
        return imagesUrls;
    }

    public void setUuid(String uuid) {
        this.uuid = uuid;
    }

    public void setImagesUrls(List<String> imagesUrls) {
        this.imagesUrls = imagesUrls;
    }

    public Price getPrice() {
        return price;
    }

    public void setPrice(Price price) {
        this.price = price;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public List<String> getSelector() {
        return selector;
    }

    public void setSelector(List<String> selector) {
        this.selector = selector;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        ArticleKind that = (ArticleKind) o;
        return Objects.equals(uuid, that.uuid) && Objects.equals(imagesUrls, that.imagesUrls) && Objects.equals(price, that.price) && Objects.equals(quantity, that.quantity) && Objects.equals(selector, that.selector);
    }

    @Override
    public int hashCode() {
        return Objects.hash(uuid, imagesUrls, price, quantity, selector);
    }

    @Override
    public String toString() {
        return "ArticleKind{" +
                "uuid='" + uuid + '\'' +
                ", imagesUrls=" + imagesUrls +
                ", price=" + price +
                ", quantity=" + quantity +
                ", selector=" + selector +
                '}';
    }
}

/**
 * ### Subscription : BaseEntity
 * *[i]**  Représente la souscription au plans de facturation d'une Boutique
 * <p>
 * start: DateTime (Debut de l'activation de la boutique)
 * end: DateTime (Fin de l'activation de la boutique)
 * features: @Feature[] | Null (les Options de la souscription, si null @Offer.features est utilisé)
 * offer: @Offer
 * shop: @Shop
 * payment: @Payment
 */

package com.neiba.tech.data.models;

import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.Price;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.Map;

@RethinkTable(tableName = "subscriptions")
public class Subscription extends BaseEntityModel {
    private OffsetDateTime start;
    private OffsetDateTime end;
    private Price price;
    private String offerId;
    private String shopId;
    private String paymentId;
    private List<String> lastPaymentsIds;
    private List<String> featuresIds;
    private Map<String, Integer> featuresQuotas;

    // Relations

    @ReqlSingleJoin(joinColumn = "offerId")
    private Offer offer;

    @ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;

    @ReqlSingleJoin(joinColumn = "paymentId")
    private Payment payment;

    @ReqlMultipleJoin(joinColumn = "featuresIds", joinEntity = Feature.class)
    private List<Feature> features;


    // Getters and Setters

    public OffsetDateTime getStart() {
        return start;
    }

    public void setStart(OffsetDateTime start) {
        this.start = start;
    }

    public OffsetDateTime getEnd() {
        return end;
    }

    public void setEnd(OffsetDateTime end) {
        this.end = end;
    }

    public Price getPrice() {
        return price;
    }

    public void setPrice(Price price) {
        this.price = price;
    }

    public String getOfferId() {
        return offerId;
    }

    public void setOfferId(String offerId) {
        this.offerId = offerId;
    }

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shopId) {
        this.shopId = shopId;
    }

    public String getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(String paymentId) {
        this.paymentId = paymentId;
    }

    public List<String> getFeaturesIds() {
        return featuresIds;
    }

    public void setFeaturesIds(List<String> featuresIds) {
        this.featuresIds = featuresIds;
    }

    public Offer getOffer() {
        return offer;
    }

    public void setOffer(Offer offer) {
        this.offer = offer;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    public Payment getPayment() {
        return payment;
    }

    public void setPayment(Payment payment) {
        this.payment = payment;
    }

    public List<Feature> getFeatures() {
        return features;
    }

    public void setFeatures(List<Feature> features) {
        this.features = features;
    }

    public Map<String, Integer> getFeaturesQuotas() {
        return featuresQuotas;
    }

    public void setFeaturesQuotas(Map<String, Integer> featuresQuotas) {
        this.featuresQuotas = featuresQuotas;
    }

    public List<String> getLastPaymentsIds() {
        return lastPaymentsIds;
    }

    public void setLastPaymentsIds(List<String> lastPaymentsIds) {
        this.lastPaymentsIds = lastPaymentsIds;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("start", start)
                .with("end", end)
                .with("price", price)
                .with("offerId", offerId)
                .with("shopId", shopId)
                .with("paymentId", paymentId)
                .with("lastPaymentsIds", lastPaymentsIds)
                .with("featuresQuotas", featuresQuotas)
                .with("featuresIds", featuresIds);
    }
}


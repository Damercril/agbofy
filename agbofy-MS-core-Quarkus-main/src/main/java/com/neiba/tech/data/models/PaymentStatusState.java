package com.neiba.tech.data.models;


import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.data.enums.PAYMENT_STATUS;
import com.rethinkdb.model.MapObject;

/**
 * ### PaymentStatusState: BaseEntity
 *
 * 	link: @Order | @Subscription
 * 	payment: @Payment
 * 	shop: @Shop
 * 	status: Enum<ACCEPTED | FAIL>
 * 	payload: Objet (Données lié au paiement Ex. reponse du serveur)
 */
public class PaymentStatusState extends BaseEntityModel {
    private String linkId;
    private String paymentId;
    private String shopId;
    private PAYMENT_STATUS status;
    private String payload;

    // Relations

    @ReqlSingleJoin(joinColumn = "linkId")
    private Order order;
    @ReqlSingleJoin(joinColumn = "linkId")
    private Subscription subscription;

    @ReqlSingleJoin(joinColumn = "paymentId")
    private Payment payment;

    @ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;



    public PaymentStatusState() {
    }

    public String getLinkId() {
        return linkId;
    }

    public void setLinkId(String link) {
        this.linkId = link;
    }

    public String getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(String payment) {
        this.paymentId = payment;
    }

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shop) {
        this.shopId = shop;
    }

    public PAYMENT_STATUS getStatus() {
        return status;
    }

    public void setStatus(PAYMENT_STATUS status) {
        this.status = status;
    }

    public Object  getPayload() {
        return payload;
    }

    public void setPayload(String payload) {
        this.payload = payload;
    }

    public Order getOrder() {
        return order;
    }

    public void setOrder(Order order) {
        this.order = order;
    }

    public Subscription getSubscription() {
        return subscription;
    }

    public void setSubscription(Subscription subscription) {
        this.subscription = subscription;
    }

    public Payment getPayment() {
        return payment;
    }

    public void setPayment(Payment payment) {
        this.payment = payment;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("linkId", linkId)
                .with("paymentId", paymentId)
                .with("shopId", shopId)
                .with("status", status)
                .with("payload", payload);
    }
}
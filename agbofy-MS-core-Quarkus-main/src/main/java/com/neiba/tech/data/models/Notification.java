package com.neiba.tech.data.models;


import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.enums.ORDER_EVENT;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;
import java.util.Map;

/**
 * ### Notification:  BaseEntity
 * <p>
 * channel: String (Nom du channel)
 * event: String (Nom de l'event dans le message)
 * sender: @[*]
 * shop: @Shop | Null
 * senderPayload : Map<String, Object> | Null
 * receiver: @[*] | Null
 * receiverPayload : Map<String, Object> | Null
 * read: Integer (default 0, Definir a 1 si receiver est definit et read==0 || incrementer si receiver == null  )
 * closed: Boolean (Notification traité ?)
 * validity: DateTime (Temps de vie de la notification)
 */
@RethinkTable(tableName = "notifications")
public class Notification extends BaseEntityModel {
    private String channel;
    private ORDER_EVENT event;
    private String title;
    private String details;
    private String senderId;
    private String shopId;
    private Map<String, Object> senderPayload;
    private String receiverId;
    private Map<String, Object> receiverPayload;
    private Boolean read;
    private OffsetDateTime readAt;
    private Boolean closed;
    private OffsetDateTime validity;

    @ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;

    @ReqlSingleJoin(joinColumn = "senderId")
    private User senderCustomer;

    @ReqlSingleJoin(joinColumn = "senderId")
    private Shop senderShop;

    @ReqlSingleJoin(joinColumn = "senderId")
    private Client senderClient;

    // receiverId
    @ReqlSingleJoin(joinColumn = "receiverId")
    private User receiverCustomer;

    @ReqlSingleJoin(joinColumn = "receiverId")
    private Shop receiverShop;

    @ReqlSingleJoin(joinColumn = "receiverId")
    private Client receiverClient;

    // Getters et setters


    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getChannel() {
        return channel;
    }

    public void setChannel(String channel) {
        this.channel = channel;
    }

    public ORDER_EVENT getEvent() {
        return event;
    }

    public void setEvent(ORDER_EVENT event) {
        this.event = event;
    }

    public String getDetails() {
        return details;
    }

    public void setDetails(String details) {
        this.details = details;
    }

    public String getSenderId() {
        return senderId;
    }

    public void setSenderId(String senderId) {
        this.senderId = senderId;
    }

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shopId) {
        this.shopId = shopId;
    }

    public Map<String, Object> getSenderPayload() {
        return senderPayload;
    }

    public void setSenderPayload(Map<String, Object> senderPayload) {
        this.senderPayload = senderPayload;
    }

    public String getReceiverId() {
        return receiverId;
    }

    public void setReceiverId(String receiverId) {
        this.receiverId = receiverId;
    }

    public Map<String, Object> getReceiverPayload() {
        return receiverPayload;
    }

    public void setReceiverPayload(Map<String, Object> receiverPayload) {
        this.receiverPayload = receiverPayload;
    }

    public Boolean getRead() {
        return read;
    }

    public void setRead(Boolean read) {
        this.read = read;
    }

    public OffsetDateTime getReadAt() {
        return readAt;
    }

    public void setReadAt(OffsetDateTime readAt) {
        this.readAt = readAt;
    }

    public Boolean getClosed() {
        return closed;
    }

    public void setClosed(Boolean closed) {
        this.closed = closed;
    }

    public OffsetDateTime getValidity() {
        return validity;
    }

    public void setValidity(OffsetDateTime validity) {
        this.validity = validity;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    public User getSenderCustomer() {
        return senderCustomer;
    }

    public void setSenderCustomer(User senderCustomer) {
        this.senderCustomer = senderCustomer;
    }

    public Shop getSenderShop() {
        return senderShop;
    }

    public void setSenderShop(Shop senderShop) {
        this.senderShop = senderShop;
    }

    public Client getSenderClient() {
        return senderClient;
    }

    public void setSenderClient(Client senderClient) {
        this.senderClient = senderClient;
    }

    public User getReceiverCustomer() {
        return receiverCustomer;
    }

    public void setReceiverCustomer(User receiverCustomer) {
        this.receiverCustomer = receiverCustomer;
    }

    public Shop getReceiverShop() {
        return receiverShop;
    }

    public void setReceiverShop(Shop receiverShop) {
        this.receiverShop = receiverShop;
    }

    public Client getReceiverClient() {
        return receiverClient;
    }

    public void setReceiverClient(Client receiverClient) {
        this.receiverClient = receiverClient;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("channel", channel)
                .with("title", title)
                .with("event", event)
                .with("details", details)
                .with("senderId", senderId)
                .with("shopId", shopId)
                .with("senderPayload", senderPayload)
                .with("receiverId", receiverId)
                .with("receiverPayload", receiverPayload)
                .with("read", read)
                .with("readAt", readAt)
                .with("closed", closed)
                .with("validity", validity);
    }
}

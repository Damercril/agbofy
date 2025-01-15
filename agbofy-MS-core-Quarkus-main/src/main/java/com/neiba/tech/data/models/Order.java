package com.neiba.tech.data.models;


import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.PositionGPS;
import com.neiba.tech.data.enums.ORDER_STATE_STATUS;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.enums.PAYMENT_METHOD;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.Objects;

/**
 * ### Order: BaseEntity
 * <p>
 * name: LocalizedString (Nom de l'address du client - Ex. Maman, Bureau, Chez Oncle Joe, Domicile...)
 * telephone: String[] (Numeros de tel du client)
 * locality: @Locality | String (Nom de la localité de livraison - Sélectionée dans @Locality ou ecrite par le client)
 * address: LocalizedString (Address de livraison )
 * batiment: LocalizedString | Null (Numero de la maison/immeuble)
 * entry: LocalizedString | Null (Indication sur la voie d'accès - Ex. Entrée, No Portail...)
 * appartement: LocalizedString | Null (Numero de l'appartement)
 * position: PositionGPS | Null (Position GPS de la livraison)
 * note: LocalizedString (Instructions aidant à la livraison)
 * articles: Object[]
 * article: @Article
 * kindUUID: String
 * price: Price (Prix d'achat)
 * quantity : Integer (Quantité acheté)
 * articleName: LocalizedString (Nom de l'article)
 * kind: LocalizedString[] (Construit à partir du kind selectioné)
 * subTotal: Double (Montant total des articles)
 * deliveryFee : Double | Null (Montant de la livraison)
 * charges: Map<String, Double> (Les taxes et differents ajout au total)
 * total: Double (Montant total de la commande - subTotal + (deliveryFee ?? 0) + sum(charges))
 * customer: @Customer
 * deliveryMan: @DeliveryMan | Null
 * shop: @Shop
 * payment : @Payment
 * paid: Boolean (Commande payée?)
 * statusStates : List<@OrderStatusState>
 * status: Enum<CREATED|ACCEPTED|PREPARED|PICKUP|ONGOING|DELIVRED|CANCEL>
 * deliveryManPosition: @PositionTracking | Null (dernière position GPS d'un object)
 * pickupPosition: PositionGPS | Null (Position de la recuperation de la commande )
 * dropPosition: PositionGPS | Null (Position de la livraison commande)
 * otp: Integer (Code a 3 chiffre pour valider la livraison)
 */

@RethinkTable(tableName = "orders")
public class Order extends BaseEntityModel {
    private String shopId;
    private String couponCode;
    private PAYMENT_METHOD paymentMethode;
    private LocalizedString name;
    private String telephone;
    private String localityId;
    private LocalizedString address;
    private LocalizedString cityName;
    private LocalizedString buildingName;
    private LocalizedString entry;
    private LocalizedString appartement;
    private PositionGPS position;
    private LocalizedString note;
    private String deliveryManId;
    private String paymentId;
    private String clientId;
    private PositionGPS deliveryManPosition;
    private PositionGPS pickupPosition;
    private PositionGPS dropPosition;
    private String otp;
    private ORDER_STATUS status;
    private List<String> statusStatesIds;
    private List<String> articleCartIds;
    private String kindUUID;
    private String kindId;
    private Integer deliveryFee;
    private String cancelReason;
    private String deliveryComment;
    private OffsetDateTime deliveryDate;
    private OffsetDateTime reelDeliveryDate;

    // Relations ( generer les retalition ReqlSingleJoin,ReqlMultipleJoin)

    @ReqlSingleJoin(joinColumn = "localityId")
    private Locality locality;


    @ReqlSingleJoin(joinColumn = "deliveryManId")
    private DeliveryMan deliveryMan;

    @ReqlSingleJoin(joinColumn = "clientId")
    private Client client;

    //@ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;

    @ReqlSingleJoin(joinColumn = "paymentId")
    private Payment payment;

    @ReqlMultipleJoin(joinColumn = "statusStatesIds", joinEntity = OrderStatusState.class)
    private List<OrderStatusState> statusStates;

    @ReqlMultipleJoin(joinColumn = "articleCartIds", joinEntity = ArticleCart.class)
    private List<ArticleCart> articlesCartList;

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

    public String getTelephone() {
        return telephone;
    }

    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }

    public String getLocalityId() {
        return localityId;
    }

    public void setLocalityId(String localityId) {
        this.localityId = localityId;
    }

    public LocalizedString getAddress() {
        return address;
    }

    public void setAddress(LocalizedString address) {
        this.address = address;
    }

    public LocalizedString getCityName() {
        return cityName;
    }

    public void setCityName(LocalizedString cityName) {
        this.cityName = cityName;
    }

    public LocalizedString getBuildingName() {
        return buildingName;
    }

    public void setBuildingName(LocalizedString buildingName) {
        this.buildingName = buildingName;
    }

    public LocalizedString getEntry() {
        return entry;
    }

    public void setEntry(LocalizedString entry) {
        this.entry = entry;
    }

    public LocalizedString getAppartement() {
        return appartement;
    }

    public void setAppartement(LocalizedString appartement) {
        this.appartement = appartement;
    }

    public PositionGPS getPosition() {
        return position;
    }

    public void setPosition(PositionGPS position) {
        this.position = position;
    }

    public LocalizedString getNote() {
        return note;
    }

    public void setNote(LocalizedString note) {
        this.note = note;
    }

    public String getDeliveryManId() {
        return deliveryManId;
    }

    public void setDeliveryManId(String deliveryManId) {
        this.deliveryManId = deliveryManId;
    }

    public String getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(String paymentId) {
        this.paymentId = paymentId;
    }

    public String getClientId() {
        return clientId;
    }

    public void setClientId(String clientId) {
        this.clientId = clientId;
    }

    public PositionGPS getDeliveryManPosition() {
        return deliveryManPosition;
    }

    public void setDeliveryManPosition(PositionGPS deliveryManPosition) {
        this.deliveryManPosition = deliveryManPosition;
    }

    public PositionGPS getPickupPosition() {
        return pickupPosition;
    }

    public void setPickupPosition(PositionGPS pickupPosition) {
        this.pickupPosition = pickupPosition;
    }

    public PositionGPS getDropPosition() {
        return dropPosition;
    }

    public void setDropPosition(PositionGPS dropPosition) {
        this.dropPosition = dropPosition;
    }

    public String getOtp() {
        return otp;
    }

    public void setOtp(String otp) {
        this.otp = otp;
    }

    public ORDER_STATUS getStatus() {
        return status;
    }

    public void setStatus(ORDER_STATUS status) {
        this.status = status;
    }

    public List<String> getStatusStatesIds() {
        return statusStatesIds;
    }

    public void setStatusStatesIds(List<String> statusStatesIds) {
        this.statusStatesIds = statusStatesIds;
    }

    public List<String> getArticleCartIds() {
        return articleCartIds;
    }

    public void setArticleCartIds(List<String> articleCartIds) {
        this.articleCartIds = articleCartIds;
    }

    public String getKindUUID() {
        return kindUUID;
    }

    public void setKindUUID(String kindUUID) {
        this.kindUUID = kindUUID;
    }

    public String getKindId() {
        return kindId;
    }

    public void setKindId(String kindId) {
        this.kindId = kindId;
    }

    public Integer getDeliveryFee() {
        return deliveryFee;
    }

    public void setDeliveryFee(Integer deliveryFee) {
        this.deliveryFee = deliveryFee;
    }

    public Locality getLocality() {
        return locality;
    }

    public void setLocality(Locality locality) {
        this.locality = locality;
    }

    public DeliveryMan getDeliveryMan() {
        return deliveryMan;
    }

    public void setDeliveryMan(DeliveryMan deliveryMan) {
        this.deliveryMan = deliveryMan;
    }

    public Client getClient() {
        return client;
    }

    public void setClient(Client client) {
        this.client = client;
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

    public List<OrderStatusState> getStatusStates() {
        return statusStates;
    }

    public void setStatusStates(List<OrderStatusState> statusStates) {
        this.statusStates = statusStates;
    }

    public List<ArticleCart> getArticlesCartList() {
        return articlesCartList;
    }

    public void setArticlesCartList(List<ArticleCart> articlesCartList) {
        this.articlesCartList = articlesCartList;
    }

    public PAYMENT_METHOD getPaymentMethode() {
        return paymentMethode;
    }

    public void setPaymentMethode(PAYMENT_METHOD paymentMethode) {
        this.paymentMethode = paymentMethode;
    }

    public String getCouponCode() {
        return couponCode;
    }

    public void setCouponCode(String couponCode) {
        this.couponCode = couponCode;
    }

    public String getCancelReason() {
        return cancelReason;
    }

    public void setCancelReason(String cancelReason) {
        this.cancelReason = cancelReason;
    }

    public OffsetDateTime getDeliveryDate() {
        return deliveryDate;
    }

    public void setDeliveryDate(OffsetDateTime deliveryDate) {
        this.deliveryDate = deliveryDate;
    }

    public OffsetDateTime getReelDeliveryDate() {
        return reelDeliveryDate;
    }

    public void setReelDeliveryDate(OffsetDateTime reelDeliveryDate) {
        this.reelDeliveryDate = reelDeliveryDate;
    }

    public String getDeliveryComment() {
        return deliveryComment;
    }

    public void setDeliveryComment(String deliveryComment) {
        this.deliveryComment = deliveryComment;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        if (!super.equals(o)) return false;
        Order order = (Order) o;
        return Objects.equals(shopId, order.shopId) && Objects.equals(couponCode, order.couponCode) && paymentMethode == order.paymentMethode && Objects.equals(name, order.name) && Objects.equals(telephone, order.telephone) && Objects.equals(localityId, order.localityId) && Objects.equals(address, order.address) && Objects.equals(cityName, order.cityName) && Objects.equals(buildingName, order.buildingName) && Objects.equals(entry, order.entry) && Objects.equals(appartement, order.appartement) && Objects.equals(position, order.position) && Objects.equals(note, order.note) && Objects.equals(deliveryManId, order.deliveryManId) && Objects.equals(paymentId, order.paymentId) && Objects.equals(clientId, order.clientId) && Objects.equals(deliveryManPosition, order.deliveryManPosition) && Objects.equals(pickupPosition, order.pickupPosition) && Objects.equals(dropPosition, order.dropPosition) && Objects.equals(otp, order.otp) && status == order.status && Objects.equals(statusStatesIds, order.statusStatesIds) && Objects.equals(articleCartIds, order.articleCartIds) && Objects.equals(kindUUID, order.kindUUID) && Objects.equals(kindId, order.kindId) && Objects.equals(deliveryFee, order.deliveryFee) && Objects.equals(cancelReason, order.cancelReason) && Objects.equals(deliveryDate, order.deliveryDate) && Objects.equals(reelDeliveryDate, order.reelDeliveryDate) && Objects.equals(locality, order.locality) && Objects.equals(deliveryMan, order.deliveryMan) && Objects.equals(client, order.client) && Objects.equals(shop, order.shop) && Objects.equals(payment, order.payment) && Objects.equals(statusStates, order.statusStates) && Objects.equals(articlesCartList, order.articlesCartList);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), shopId, couponCode, paymentMethode, name, telephone, localityId, address, cityName, buildingName, entry, appartement, position, note, deliveryManId, paymentId, clientId, deliveryManPosition, pickupPosition, dropPosition, otp, status, statusStatesIds, articleCartIds, kindUUID, kindId, deliveryFee, cancelReason, deliveryDate, reelDeliveryDate, locality, deliveryMan, client, shop, payment, statusStates, articlesCartList);
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("shopId", shopId)
                .with("name", name)
                .with("telephone", telephone)
                .with("localityId", localityId)
                .with("address", address)
                .with("cityName", cityName)
                .with("buildingName", buildingName)
                .with("entry", entry)
                .with("appartement", appartement)
                .with("position", position)
                .with("note", note)
                .with("deliveryManId", deliveryManId)
                .with("paymentId", paymentId)
                .with("clientId", clientId)
                .with("deliveryManPosition", deliveryManPosition)
                .with("pickupPosition", pickupPosition)
                .with("dropPosition", dropPosition)
                .with("otp", otp)
                .with("status", status)
                .with("statusStatesIds", statusStatesIds)
                .with("articleCartIds", articleCartIds)
                .with("kindUUID", kindUUID)
                .with("kindId", kindId)
                .with("paymentMethode", paymentMethode)
                .with("couponCode", couponCode)
                .with("cancelReason", cancelReason)
                .with("deliveryComment", deliveryComment)
                .with("deliveryDate", deliveryDate)
                .with("reelDeliveryDate", reelDeliveryDate)
                .with("deliveryFee", deliveryFee);
    }
}

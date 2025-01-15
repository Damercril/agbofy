package com.neiba.tech.data.models;

import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.enums.ORDER_STATE_STATUS;

/**
 * ### OrderStatusState: BaseEntity
 * <p>
 * order: @Order
 * shop: @Shop
 * status: Enum<CREATED | ACCEPTED | PREPARED | PICKUP | ONGOING | DELIVRED | CANCEL | RECEIPT | OTP_FAIL | CASH_PAID | MOBILE_PAID | ONLINE_PAID>
 * comment: String (Commentaire)
 * link: @[*] (Lien vers l'utilisateur qui fait l'action)
 */
@RethinkTable(tableName = "order_status_states")
public class OrderStatusState extends BaseEntityModel {
    private String orderId;
    private String shopId;
    private String comment;
    private String linkId;
    private ORDER_STATE_STATUS status;

    // Relations

    @ReqlSingleJoin(joinColumn = "orderId")
    private Order order;

    @ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;


    @ReqlSingleJoin(joinColumn = "linkId")
    private User link;

    public OrderStatusState() {
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String order) {
        this.orderId = order;
    }

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shop) {
        this.shopId = shop;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String commentaire) {
        this.comment = commentaire;
    }

    public String getLinkId() {
        return linkId;
    }

    public void setLinkId(String link) {
        this.linkId = link;
    }

    public ORDER_STATE_STATUS getStatus() {
        return status;
    }

    public void setStatus(ORDER_STATE_STATUS status) {
        this.status = status;
    }
}
package com.neiba.tech.data.models;


import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.enums.PAYMENT_METHOD;
import com.neiba.tech.data.enums.PAYMENT_STATUS;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;
import java.util.Map;

/**
 * ### Payment: BaseEntity
 * *[i] (SYSTEM)** Moyens de paiement disponible dans l'application
 * <p>
 * name: String
 * image: String (Url du logo - 512x512)
 * cloudFunction: String (Nom de la cloud Function à appelé pour initier le paiement)
 * moyen: Enum<CASH|MOBILE|ONLINE|FREE>
 * arguments : Map<String,Object> | Null (Parametres transmis a la fonction)
 * - [name:String]: Object
 * - label : String (Nom du parametre)
 * - type: Enum<NUMBER|PHONE|STRING> (Type de donnée)
 * - default: Any (Valeur ) par defaut
 * - format: String | Null (Format utiliser pour la validation)
 * orders: List<@Order>
 * subscription: List<Subscription>
 */

@RethinkTable(tableName = "payments")
public class Payment extends BaseEntityModel {
    private PAYMENT_METHOD paymentMode;
    private String paymentNumber;
    private String operator;
    private String externalId;
    private String internalId;
    private String gateway;
    private PAYMENT_STATUS paymentStatus;
    private String paymentType;
    private String currency;
    private Integer amount;
    private Map<String, Object> gatewayResponse;

    private OffsetDateTime processedAt;


    public PAYMENT_METHOD getPaymentMode() {
        return paymentMode;
    }

    public void setPaymentMode(PAYMENT_METHOD paymentMode) {
        this.paymentMode = paymentMode;
    }

    public String getPaymentNumber() {
        return paymentNumber;
    }

    public void setPaymentNumber(String paymentNumber) {
        this.paymentNumber = paymentNumber;
    }

    public String getOperator() {
        return operator;
    }

    public void setOperator(String operator) {
        this.operator = operator;
    }

    public String getExternalId() {
        return externalId;
    }

    public void setExternalId(String externalId) {
        this.externalId = externalId;
    }

    public String getInternalId() {
        return internalId;
    }

    public void setInternalId(String internalId) {
        this.internalId = internalId;
    }

    public String getCurrency() {
        return currency;
    }

    public void setCurrency(String currency) {
        this.currency = currency;
    }

    public String getGateway() {
        return gateway;
    }

    public void setGateway(String gateway) {
        this.gateway = gateway;
    }

    public PAYMENT_STATUS getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(PAYMENT_STATUS paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public String getPaymentType() {
        return paymentType;
    }

    public void setPaymentType(String paymentType) {
        this.paymentType = paymentType;
    }

    public Integer getAmount() {
        return amount;
    }

    public void setAmount(Integer amount) {
        this.amount = amount;
    }

    public Map<String, Object> getGatewayResponse() {
        return gatewayResponse;
    }

    public void setGatewayResponse(Map<String, Object> gatewayResponse) {
        this.gatewayResponse = gatewayResponse;
    }

    public OffsetDateTime getProcessedAt() {
        return processedAt;
    }

    public void setProcessedAt(OffsetDateTime processedAt) {
        this.processedAt = processedAt;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("paymentMode", paymentMode)
                .with("paymentNumber", paymentNumber)
                .with("operator", operator)
                .with("internalId", internalId)
                .with("currency", currency)
                .with("externalId", externalId)
                .with("gateway", gateway)
                .with("processedAt", processedAt)
                .with("paymentStatus", paymentStatus)
                .with("paymentType", paymentType)
                .with("gatewayResponse", gatewayResponse)
                .with("amount", amount);
    }
}
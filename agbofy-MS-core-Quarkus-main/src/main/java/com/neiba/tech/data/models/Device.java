package com.neiba.tech.data.models;


import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.RethinkTable;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;
import java.util.Date;
import java.util.Map;

@RethinkTable(tableName = "devices")
public class Device extends BaseEntityModel {

    private String uid;
    private String userId;
    private String shopId;
    private String model;
    private String os;
    private String brand;
    private String name;
    private String tokenFCM;
    private String socket;
    private String key;
    private Long parentId;

    // information for tracking
    private Map<Date, Double> batteryLevels;
    private Map<Date, Double> temperatures;

    public Device() {
        super();
    }

    public Device(OffsetDateTime createdAt, Boolean deleted, OffsetDateTime deletedAt, String id, Boolean isActive, OffsetDateTime lastUpdated, String uid, String model, String os, String brand, String name, String tokenFCM, String socket, String key, Long parentId, Map<Date, Double> batteryLevels, Map<Date, Double> temperatures) {

        this.setId(id);
        this.setCreatedAt(createdAt);
        this.setDeleted(deleted);
        this.setDeletedAt(deletedAt);
        this.setIsActive(isActive);
        this.setLastUpdated(lastUpdated);
        this.uid = uid;
        this.model = model;
        this.os = os;
        this.brand = brand;
        this.name = name;
        this.tokenFCM = tokenFCM;
        this.socket = socket;
        this.key = key;
        this.parentId = parentId;
        this.batteryLevels = batteryLevels;
        this.temperatures = temperatures;
    }

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shopId) {
        this.shopId = shopId;
    }

    public String getUid() {
        return uid;
    }

    public void setUid(String uid) {
        this.uid = uid;
    }

    public String getModel() {
        return model;
    }

    public void setModel(String model) {
        this.model = model;
    }

    public String getOs() {
        return os;
    }

    public void setOs(String os) {
        this.os = os;
    }

    public String getBrand() {
        return brand;
    }

    public void setBrand(String brand) {
        this.brand = brand;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getTokenFCM() {
        return tokenFCM;
    }

    public void setTokenFCM(String tokenFCM) {
        this.tokenFCM = tokenFCM;
    }

    public String getSocket() {
        return socket;
    }

    public void setSocket(String socket) {
        this.socket = socket;
    }

    public String getKey() {
        return key;
    }

    public void setKey(String key) {
        this.key = key;
    }

    public Long getParentId() {
        return parentId;
    }

    public void setParentId(Long parentId) {
        this.parentId = parentId;
    }

    public Map<Date, Double> getBatteryLevels() {
        return batteryLevels;
    }

    public void setBatteryLevels(Map<Date, Double> batteryLevels) {
        this.batteryLevels = batteryLevels;
    }

    public Map<Date, Double> getTemperatures() {
        return temperatures;
    }

    public void setTemperatures(Map<Date, Double> temperatures) {
        this.temperatures = temperatures;
    }


    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }


    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("uid", uid)
                .with("userId", userId)
                .with("shopId", shopId)
                .with("model", model)
                .with("os", os)
                .with("brand", brand)
                .with("name", name)
                .with("tokenFCM", tokenFCM)
                .with("socket", socket)
                .with("key", key)
                .with("parentId", parentId);
    }
}

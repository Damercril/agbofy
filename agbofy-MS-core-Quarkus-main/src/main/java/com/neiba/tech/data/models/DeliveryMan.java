package com.neiba.tech.data.models;


import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.rethinkdb.model.MapObject;

import java.util.List;

@RethinkTable(tableName = "deliverymen", singleMediaField = "avatar", dropDownFieldsName = {"firstName", "lastName"})
public class DeliveryMan extends Person {

    private String email;
    private String password;
    private String phone;
    private String shopId;
    private Boolean isPublic;
    private Boolean online;
    private String verificationCode;
    private String addressId;
    private List<String> identities;

    // Relations


    @ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;

    @ReqlSingleJoin(joinColumn = "addressId")
    private Address address;


    public DeliveryMan() {
    }

    public DeliveryMan(String email, String password, String phone, String shopId, Boolean isPublic, Boolean online, String addressId) {
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.shopId = shopId;
        this.isPublic = isPublic;
        this.online = online;
        this.addressId = addressId;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shopId) {
        this.shopId = shopId;
    }

    public Boolean getPublic() {
        return isPublic;
    }

    public void setPublic(Boolean aPublic) {
        isPublic = aPublic;
    }

    public Boolean getOnline() {
        return online;
    }

    public void setOnline(Boolean online) {
        this.online = online;
    }

    public String getAddressId() {
        return addressId;
    }

    public List<String> getIdentities() {
        return identities;
    }

    public void setIdentities(List<String> identities) {
        this.identities = identities;
    }

    public void setAddressId(String addressId) {
        this.addressId = addressId;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    public Address getAddress() {
        return address;
    }

    public void setAddress(Address address) {
        this.address = address;
    }

    public String getVerificationCode() {
        return verificationCode;
    }

    public void setVerificationCode(String verificationCode) {
        this.verificationCode = verificationCode;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("email", email)
                .with("password", password)
                .with("verificationCode", verificationCode)
                .with("phone", phone)
                .with("shopId", shopId)
                .with("isPublic", isPublic)
                .with("online", online)
                .with("identities", identities)
                .with("addressId", addressId);
    }
}

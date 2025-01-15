package com.neiba.tech.data.models;


import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.rethinkdb.model.MapObject;

import java.util.List;

@RethinkTable(tableName = "clients")
public class Client extends Person {

    private String email;
    private String password;
    private String phone;
    private Boolean anonymous;
    private List<String> addressIds;
    private List<String> shopsIds;

    // Relations
    @ReqlMultipleJoin(joinColumn = "addressIds", joinEntity = Address.class)
    private List<Address> addresses;

    @ReqlMultipleJoin(joinColumn = "shopsIds", joinEntity = Shop.class)
    private List<Shop> shops;

    public Client() {
    }

    public Client(String email, String password, String phone, List<String> addressIds, List<String> shopsIds) {
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.addressIds = addressIds;
        this.shopsIds = shopsIds;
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

    public List<String> getAddressIds() {
        return addressIds;
    }

    public void setAddressIds(List<String> addressIds) {
        this.addressIds = addressIds;
    }

    public List<String> getShopsIds() {
        return shopsIds;
    }

    public void setShopsIds(List<String> shopsIds) {
        this.shopsIds = shopsIds;
    }

    public List<Address> getAddresses() {
        return addresses;
    }

    public void setAddresses(List<Address> addresses) {
        this.addresses = addresses;
    }

    public List<Shop> getShops() {
        return shops;
    }

    public void setShops(List<Shop> shops) {
        this.shops = shops;
    }

    public Boolean getAnonymous() {
        return anonymous;
    }

    public void setAnonymous(Boolean anonymous) {
        this.anonymous = anonymous;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("email", email)
                .with("password", password)
                .with("phone", phone)
                .with("anonymous", anonymous)
                .with("addressIds", addressIds)
                .with("shopsIds", shopsIds);
    }
}

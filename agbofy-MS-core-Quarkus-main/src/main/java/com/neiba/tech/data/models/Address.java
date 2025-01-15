package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.PositionGPS;
import com.rethinkdb.model.MapObject;

import java.util.List;

@RethinkTable(tableName = "addresses")
public class Address extends BaseEntityModel {
     private LocalizedString name;
     private LocalizedString cityName;
     private LocalizedString stateName;
     private LocalizedString countryName;
     private LocalizedString streetName;
    private List<String> telephone;
    private String localityId; // ID de Locality ou String directe
    private LocalizedString address;
    private LocalizedString building;
    private LocalizedString entry;
    private LocalizedString appartement;
    private PositionGPS position;

    @ReqlSingleJoin(joinColumn = "localityId")
    private Locality locality;

    public LocalizedString getName() {
        return name;
    }

    public void setName(LocalizedString name) {
        this.name = name;
    }

    public List<String> getTelephone() {
        return telephone;
    }

    public void setTelephone(List<String> telephone) {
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

    public LocalizedString getBuilding() {
        return building;
    }

    public void setBuilding(LocalizedString batiment) {
        this.building = batiment;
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

    public Locality getLocality() {
        return locality;
    }

    public void setLocality(Locality locality) {
        this.locality = locality;
    }

    public LocalizedString getCityName() {
        return cityName;
    }

    public void setCityName(LocalizedString cityName) {
        this.cityName = cityName;
    }

    public LocalizedString getStateName() {
        return stateName;
    }

    public void setStateName(LocalizedString stateName) {
        this.stateName = stateName;
    }

    public LocalizedString getCountryName() {
        return countryName;
    }

    public void setCountryName(LocalizedString countryName) {
        this.countryName = countryName;
    }

    public LocalizedString getStreetName() {
        return streetName;
    }

    public void setStreetName(LocalizedString streetName) {
        this.streetName = streetName;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("name", name)
                .with("telephone", telephone)
                .with("localityId", localityId)
                .with("address", address)
                .with("building", building)
                .with("entry", entry)
                .with("appartement", appartement)
                .with("cityName", cityName)
                .with("stateName", stateName)
                .with("countryName", countryName)
                .with("streetName", streetName)
                .with("position", position);
    }
}

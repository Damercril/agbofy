package com.neiba.tech.data.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.FilterField;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.enums.GENDER;
import com.rethinkdb.model.MapObject;

/**
 * ### Person : BaseEntity
 * user: @_User
 * email: String
 * firstName: String
 * lastName: String
 * image: String | Null (Url de l'avatar - 512x512)
 * myNotesAndComments: List<@NoteAndComment>
 * myReports: List<@Abuse>
 * noteAndComments: List<@NoteAndComment>
 * abuses: List<@Abuse>
 * notifications: List<@Notification>
 * orders: List<@Order>
 */
@RethinkTable(tableName = "persons", singleMediaField = "avatar")
public class Person extends BaseEntityModel {

    @FilterField()
    private String firstName;
    @FilterField()
    private String lastName;
    private String avatar;
    private GENDER gender;


    public Person() {
    }

    public String getFirstName() {
        return firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public String getAvatar() {
        return avatar;
    }


    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public GENDER getGender() {
        return gender;
    }

    public void setGender(GENDER gender) {
        this.gender = gender;
    }

    @JsonIgnore
    public String getHumanName() {
        String humanName = ((firstName == null || firstName.isEmpty() ? "" : firstName) + " " + (lastName == null || lastName.isEmpty() ? "" : lastName)).trim();

        humanName = humanName.isEmpty() ? "Agbofy User" : humanName;

        return humanName;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("firstName", firstName)
                .with("lastName", lastName)
                .with("avatar", avatar)
                .with("gender", gender);
    }
}
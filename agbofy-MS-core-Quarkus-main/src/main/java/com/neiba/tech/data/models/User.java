package com.neiba.tech.data.models;


import com.fasterxml.jackson.annotation.JsonIgnore;
import com.neiba.tech.core.annotations.FilterField;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.enums.VERIFICATION_STATE;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;

@RethinkTable(tableName = "users")
public class User extends Person {

    // for user connected with Google Apple or other
    private String externalAuthIdentifier;


    @FilterField()
    private String email;
    private String phone;
    private Boolean emailVerified = Boolean.FALSE;
    private OffsetDateTime emailVerifiedAt;

    @FilterField()
    private String pseudonyme;

    private String password;
    @JsonIgnore
    private String lastPassword;
    @JsonIgnore
    private OffsetDateTime lastPasswordDate;

    private VERIFICATION_STATE verificationState;
    private OffsetDateTime lastAccountStateChangeDate;


    private Boolean accountCreateWithRS;
    private String accountWithRS;
    private String lastAccountWithRSToken;
    private OffsetDateTime lastAccountWithRSTokenDate;


    public String getExternalAuthIdentifier() {
        return externalAuthIdentifier;
    }

    public void setExternalAuthIdentifier(String externalAuthIdentifier) {
        this.externalAuthIdentifier = externalAuthIdentifier;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Boolean getEmailVerified() {
        return emailVerified;
    }

    public void setEmailVerified(Boolean emailVerified) {
        this.emailVerified = emailVerified;
    }

    public OffsetDateTime getEmailVerifiedAt() {
        return emailVerifiedAt;
    }

    public void setEmailVerifiedAt(OffsetDateTime emailVerifiedAt) {
        this.emailVerifiedAt = emailVerifiedAt;
    }

    public String getPseudonyme() {
        return pseudonyme;
    }

    public void setPseudonyme(String pseudonyme) {
        this.pseudonyme = pseudonyme;
    }


    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    @JsonIgnore
    public String getLastPassword() {
        return lastPassword;
    }

    public void setLastPassword(String lastPassword) {
        this.lastPassword = lastPassword;
    }

    @JsonIgnore
    public OffsetDateTime getLastPasswordDate() {
        return lastPasswordDate;
    }

    public void setLastPasswordDate(OffsetDateTime lastPasswordDate) {
        this.lastPasswordDate = lastPasswordDate;
    }

    public VERIFICATION_STATE getVerificationState() {
        return verificationState;
    }

    public void setVerificationState(VERIFICATION_STATE verificationState) {
        this.verificationState = verificationState;
    }

    public OffsetDateTime getLastAccountStateChangeDate() {
        return lastAccountStateChangeDate;
    }

    public void setLastAccountStateChangeDate(OffsetDateTime lastAccountStateChangeDate) {
        this.lastAccountStateChangeDate = lastAccountStateChangeDate;
    }

    public Boolean getAccountCreateWithRS() {
        return accountCreateWithRS;
    }

    public void setAccountCreateWithRS(Boolean accountCreateWithRS) {
        this.accountCreateWithRS = accountCreateWithRS;
    }

    public String getAccountWithRS() {
        return accountWithRS;
    }

    public void setAccountWithRS(String accountWithRS) {
        this.accountWithRS = accountWithRS;
    }

    public String getLastAccountWithRSToken() {
        return lastAccountWithRSToken;
    }

    public void setLastAccountWithRSToken(String lastAccountWithRSToken) {
        this.lastAccountWithRSToken = lastAccountWithRSToken;
    }

    public OffsetDateTime getLastAccountWithRSTokenDate() {
        return lastAccountWithRSTokenDate;
    }

    public void setLastAccountWithRSTokenDate(OffsetDateTime lastAccountWithRSTokenDate) {
        this.lastAccountWithRSTokenDate = lastAccountWithRSTokenDate;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }


    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("externalAuthIdentifier", externalAuthIdentifier)
                .with("email", email)
                .with("phone", phone)
                .with("emailVerified", emailVerified)
                .with("emailVerifiedAt", emailVerifiedAt)
                .with("pseudonyme", pseudonyme)
                .with("password", password)
                .with("lastPassword", lastPassword)
                .with("lastPasswordDate", lastPasswordDate)
                .with("verificationState", verificationState)
                .with("lastAccountStateChangeDate", lastAccountStateChangeDate)
                .with("accountCreateWithRS", accountCreateWithRS)
                .with("accountWithRS", accountWithRS)
                .with("lastAccountWithRSToken", lastAccountWithRSToken)
                .with("lastAccountWithRSTokenDate", lastAccountWithRSTokenDate);
    }
}

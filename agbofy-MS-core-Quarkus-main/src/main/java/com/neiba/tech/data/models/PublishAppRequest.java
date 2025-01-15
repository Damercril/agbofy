/**
 */


package com.neiba.tech.data.models;

import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.Theme;
import com.neiba.tech.data.enums.REQUEST_STATUS;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;

@RethinkTable(tableName = "publish_app_requests")
public class PublishAppRequest extends BaseEntityModel {
    private String customerId;
    private String shopId;
    private String appName;
    private String comment;
    private String appShortDescription;
    private String appLongDescription;
    private String appIcon;
    private String appVersion;
    private String appVersionCode;
    private OffsetDateTime requestProcessDate;
    private String language;
    private Theme lightTheme;
    private Theme darkTheme;
    private REQUEST_STATUS requestStatus;

    // virtual
    @ReqlSingleJoin(joinColumn = "shopId")
    private Shop shop;
    @ReqlSingleJoin(joinColumn = "customerId")
    private User customer;


    public String getCustomerId() {
        return customerId;
    }

    public void setCustomerId(String customerId) {
        this.customerId = customerId;
    }

    public String getShopId() {
        return shopId;
    }

    public void setShopId(String shopId) {
        this.shopId = shopId;
    }

    public String getAppName() {
        return appName;
    }

    public void setAppName(String appName) {
        this.appName = appName;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public String getAppVersion() {
        return appVersion;
    }

    public void setAppVersion(String appVersion) {
        this.appVersion = appVersion;
    }

    public String getAppVersionCode() {
        return appVersionCode;
    }

    public void setAppVersionCode(String appVersionCode) {
        this.appVersionCode = appVersionCode;
    }

    public OffsetDateTime getRequestProcessDate() {
        return requestProcessDate;
    }

    public void setRequestProcessDate(OffsetDateTime requestProcessDate) {
        this.requestProcessDate = requestProcessDate;
    }

    public String getLanguage() {
        return language;
    }

    public void setLanguage(String language) {
        this.language = language;
    }

    public Theme getLightTheme() {
        return lightTheme;
    }

    public void setLightTheme(Theme lightTheme) {
        this.lightTheme = lightTheme;
    }

    public Theme getDarkTheme() {
        return darkTheme;
    }

    public void setDarkTheme(Theme darkTheme) {
        this.darkTheme = darkTheme;
    }

    public Shop getShop() {
        return shop;
    }

    public void setShop(Shop shop) {
        this.shop = shop;
    }

    public User getCustomer() {
        return customer;
    }

    public void setCustomer(User customer) {
        this.customer = customer;
    }

    public String getAppShortDescription() {
        return appShortDescription;
    }

    public void setAppShortDescription(String appShortDescription) {
        this.appShortDescription = appShortDescription;
    }

    public String getAppLongDescription() {
        return appLongDescription;
    }

    public void setAppLongDescription(String appLongDescription) {
        this.appLongDescription = appLongDescription;
    }

    public String getAppIcon() {
        return appIcon;
    }

    public void setAppIcon(String appIcon) {
        this.appIcon = appIcon;
    }

    public REQUEST_STATUS getRequestStatus() {
        return requestStatus;
    }

    public void setRequestStatus(REQUEST_STATUS requestStatus) {
        this.requestStatus = requestStatus;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("customerId", customerId)
                .with("shopId", shopId)
                .with("appName", appName)
                .with("comment", comment)
                .with("appShortDescription", appShortDescription)
                .with("appLongDescription", appLongDescription)
                .with("appIcon", appIcon)
                .with("appVersion", appVersion)
                .with("appVersionCode", appVersionCode)
                .with("requestProcessDate", requestProcessDate)
                .with("language", language)
                .with("lightTheme", lightTheme)
                .with("darkTheme", darkTheme)
                .with("requestStatus", requestStatus);
    }
}


package com.neiba.tech.data;


import java.io.Serializable;
import java.util.List;

/**
 * name: LocalizedString (Nom de l'attribut)
 * values : Map<String,LocalizedString> (Valeurs possible des attributs)
 */
public class StoresData implements Serializable {
    private LocalizedString googlePlayShortDescription;
    private LocalizedString googlePlayFullDescription;
    private LocalizedString googlePlayTitle;
    private List<String> googlePlayKeywords;
    private String googlePlayAppCategory;
    private String googlePlayAppType;
    private String androidPackageName;
    private String logoUrl;
    private String presentationCoverUrl;

    // apple data
    private LocalizedString appleShortDescription;
    private LocalizedString appleFullDescription;
    private LocalizedString appleTitle;
    private List<String> appleKeywords;
    private String appleAppCategory;
    private String appleAppType;
    private String iosBundleId;

    public StoresData() {
    }

    public StoresData(LocalizedString googlePlayShortDescription, LocalizedString googlePlayFullDescription, LocalizedString googlePlayTitle, List<String> googlePlayKeywords, String googlePlayAppCategory, String googlePlayAppType, String androidPackageName, LocalizedString appleShortDescription, LocalizedString appleFullDescription, LocalizedString appleTitle, List<String> appleKeywords, String appleAppCategory, String appleAppType, String iosBundleId) {
        this.googlePlayShortDescription = googlePlayShortDescription;
        this.googlePlayFullDescription = googlePlayFullDescription;
        this.googlePlayTitle = googlePlayTitle;
        this.googlePlayKeywords = googlePlayKeywords;
        this.googlePlayAppCategory = googlePlayAppCategory;
        this.googlePlayAppType = googlePlayAppType;
        this.androidPackageName = androidPackageName;
        this.appleShortDescription = appleShortDescription;
        this.appleFullDescription = appleFullDescription;
        this.appleTitle = appleTitle;
        this.appleKeywords = appleKeywords;
        this.appleAppCategory = appleAppCategory;
        this.appleAppType = appleAppType;
        this.iosBundleId = iosBundleId;
    }

    public LocalizedString getGooglePlayShortDescription() {
        return googlePlayShortDescription;
    }

    public void setGooglePlayShortDescription(LocalizedString googlePlayShortDescription) {
        this.googlePlayShortDescription = googlePlayShortDescription;
    }

    public LocalizedString getGooglePlayFullDescription() {
        return googlePlayFullDescription;
    }

    public String getAndroidPackageName() {
        return androidPackageName;
    }

    public void setAndroidPackageName(String androidPackageName) {
        this.androidPackageName = androidPackageName;
    }

    public String getIosBundleId() {
        return iosBundleId;
    }

    public void setIosBundleId(String iosBundleId) {
        this.iosBundleId = iosBundleId;
    }

    public void setGooglePlayFullDescription(LocalizedString googlePlayFullDescription) {
        this.googlePlayFullDescription = googlePlayFullDescription;
    }

    public LocalizedString getGooglePlayTitle() {
        return googlePlayTitle;
    }

    public void setGooglePlayTitle(LocalizedString googlePlayTitle) {
        this.googlePlayTitle = googlePlayTitle;
    }

    public List<String> getGooglePlayKeywords() {
        return googlePlayKeywords;
    }

    public void setGooglePlayKeywords(List<String> googlePlayKeywords) {
        this.googlePlayKeywords = googlePlayKeywords;
    }

    public String getGooglePlayAppCategory() {
        return googlePlayAppCategory;
    }

    public void setGooglePlayAppCategory(String googlePlayAppCategory) {
        this.googlePlayAppCategory = googlePlayAppCategory;
    }

    public String getGooglePlayAppType() {
        return googlePlayAppType;
    }

    public void setGooglePlayAppType(String googlePlayAppType) {
        this.googlePlayAppType = googlePlayAppType;
    }

    public LocalizedString getAppleShortDescription() {
        return appleShortDescription;
    }

    public void setAppleShortDescription(LocalizedString appleShortDescription) {
        this.appleShortDescription = appleShortDescription;
    }

    public LocalizedString getAppleFullDescription() {
        return appleFullDescription;
    }

    public void setAppleFullDescription(LocalizedString appleFullDescription) {
        this.appleFullDescription = appleFullDescription;
    }

    public LocalizedString getAppleTitle() {
        return appleTitle;
    }

    public void setAppleTitle(LocalizedString appleTitle) {
        this.appleTitle = appleTitle;
    }

    public List<String> getAppleKeywords() {
        return appleKeywords;
    }

    public void setAppleKeywords(List<String> appleKeywords) {
        this.appleKeywords = appleKeywords;
    }

    public String getAppleAppCategory() {
        return appleAppCategory;
    }

    public void setAppleAppCategory(String appleAppCategory) {
        this.appleAppCategory = appleAppCategory;
    }

    public String getAppleAppType() {
        return appleAppType;
    }

    public void setAppleAppType(String appleAppType) {
        this.appleAppType = appleAppType;
    }

    public String getLogoUrl() {
        return logoUrl;
    }

    public void setLogoUrl(String logoUrl) {
        this.logoUrl = logoUrl;
    }

    public String getPresentationCoverUrl() {
        return presentationCoverUrl;
    }

    public void setPresentationCoverUrl(String presentationCoverUrl) {
        this.presentationCoverUrl = presentationCoverUrl;
    }
}

/**
 * ### Shop : BaseEntity
 * *[i]**  Représente une Boutique
 * <p>
 * image: String (Url du logo - 512x512)
 * favicon: String (Url du favicon web - 48x48)
 * splash: Map<String,Object> (Info splash)
 * - image: String (Url de l'image centrée | Défaut url du logo  | 512x512)
 * - text: Color
 * - surface: Color
 * - copyright: LocalizedString
 * name: LocalizedString (Nom du store)
 * description: LocalizedString (Description du shop, contient du Markdown et du code liquidjs)
 * maintenance: Boolean (En Mode maintenance ?)
 * active: Boolean (Peut vendre ?)
 * delivery: Boolean (Peut livrer ?)
 * address: @Address | Null (Address de la boutique)
 * articles: List<@Subscription>
 * stock: List<@ArticleStockKind>
 * subscriptions: List<@Article>
 * notesAndComments: List<@NoteAndComment>
 * orderStatusStates: <OrderStatusState>
 * abuses: List<@Abuse>
 * language: String (Langue code)
 * domain: String (Nom Domaine personnalisé - Tld)
 * storeLinks: Map<String,String> (Liens des stores)
 * socialLinks: Map<String,String> (Liens des réseaux sociaux)
 * theme: Map<String,Object> (Theme du shop)
 * - light:Map<String, Object> (Light theme)
 * - color: Map<String,Color> (Primary Color)
 * - text: Color
 * - surface: Color
 * - secondary: Map<String,Color> (Secondary Color)
 * - text: Color
 * - surface: Color
 * - tenary: Map<String,Color> (Tenary Color)
 * - text: Color
 * - surface: Color
 * - dark: Map<String, Object> (Dark theme)
 * - color: Map<String,Color> (Primary Color)
 * - text: Color
 * - surface: Color
 * - secondary: Map<String,Color> (Secondary Color)
 * - text: Color
 * - surface: Color
 * - tenary: Map<String,Color> (Tenary Color)
 * - text: Color
 * - surface: Color
 */


package com.neiba.tech.data.models;

import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.ReqlOneToManyJoin;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.Splash;
import com.neiba.tech.data.StoresData;
import com.neiba.tech.data.Theme;
import com.neiba.tech.data.enums.CUSTOMER_SHOPPING_LEVEL;
import com.neiba.tech.data.enums.SHOP_CATEGORY;
import com.neiba.tech.data.enums.USAGE_TYPE;
import com.rethinkdb.model.MapObject;

import java.util.List;
import java.util.Map;
import java.util.Set;

@RethinkTable(tableName = "shops", singleMediaField = "image")
public class Shop extends BaseEntityModel {
    private String customerId;
    private String image;
    private String favicon;
    private String localDomain;
    private String email;
    private String domain;
    private Splash splash;
    private LocalizedString name;
    private LocalizedString description;
    private Boolean maintenance;
    private Boolean active;
    private Boolean delivery;
    private String addressId;
    private String currency;
    private List<String> subscriptionIds;
    private List<String> abuseIds;
    private String language;
    private Theme lightTheme;
    private Theme darkTheme;
    private Map<String, String> storeLinks;
    private Map<String, String> socialLinks;
    private Set<JobHour> hours;

    private StoresData storesData;


    private CUSTOMER_SHOPPING_LEVEL level;
    private String otherSalePlatform;

    private SHOP_CATEGORY category;
    private USAGE_TYPE usageType;

    // Relations
    @ReqlSingleJoin(joinColumn = "addressId")
    private Address address;

    @ReqlMultipleJoin(joinColumn = "subscriptionIds", joinEntity = Subscription.class)
    private List<Subscription> subscriptions;

    @ReqlOneToManyJoin(joinColumn = "link", joinEntity = NoteAndComment.class)
    private List<NoteAndComment> noteAndComments;

    @ReqlMultipleJoin(joinColumn = "abuseIds", joinEntity = Abuse.class)
    private List<Abuse> abuses;


    // ... autres relations pour subscriptions, notesAndComments, etc.

    // Getters and Setters


    public String getLocalDomain() {
        return localDomain;
    }

    public void setLocalDomain(String localDomain) {
        this.localDomain = localDomain;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public String getFavicon() {
        return favicon;
    }

    public void setFavicon(String favicon) {
        this.favicon = favicon;
    }

    public Splash getSplash() {
        return splash;
    }

    public void setSplash(Splash splash) {
        this.splash = splash;
    }

    public LocalizedString getName() {
        return name;
    }

    public void setName(LocalizedString name) {
        this.name = name;
    }

    public LocalizedString getDescription() {
        return description;
    }

    public void setDescription(LocalizedString description) {
        this.description = description;
    }

    public Boolean getMaintenance() {
        return maintenance;
    }

    public void setMaintenance(Boolean maintenance) {
        this.maintenance = maintenance;
    }

    public Boolean getActive() {
        return active;
    }

    public void setActive(Boolean active) {
        this.active = active;
    }

    public Boolean getDelivery() {
        return delivery;
    }

    public void setDelivery(Boolean delivery) {
        this.delivery = delivery;
    }

    public String getAddressId() {
        return addressId;
    }

    public void setAddressId(String addressId) {
        this.addressId = addressId;
    }

    public List<String> getSubscriptionIds() {
        return subscriptionIds;
    }

    public void setSubscriptionIds(List<String> subscriptionIds) {
        this.subscriptionIds = subscriptionIds;
    }

    public List<String> getAbuseIds() {
        return abuseIds;
    }

    public void setAbuseIds(List<String> abuseIds) {
        this.abuseIds = abuseIds;
    }

    public String getLanguage() {
        return language;
    }

    public void setLanguage(String language) {
        this.language = language;
    }

    public String getDomain() {
        return domain;
    }

    public void setDomain(String domain) {
        this.domain = domain;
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

    public Map<String, String> getStoreLinks() {
        return storeLinks;
    }

    public void setStoreLinks(Map<String, String> storeLinks) {
        this.storeLinks = storeLinks;
    }

    public Map<String, String> getSocialLinks() {
        return socialLinks;
    }

    public void setSocialLinks(Map<String, String> socialLinks) {
        this.socialLinks = socialLinks;
    }

    public Address getAddress() {
        return address;
    }

    public void setAddress(Address address) {
        this.address = address;
    }

    public List<Subscription> getSubscriptions() {
        return subscriptions;
    }

    public void setSubscriptions(List<Subscription> subscriptions) {
        this.subscriptions = subscriptions;
    }

    public List<NoteAndComment> getNoteAndComments() {
        return noteAndComments;
    }

    public void setNoteAndComments(List<NoteAndComment> noteAndComments) {
        this.noteAndComments = noteAndComments;
    }

    public List<Abuse> getAbuses() {
        return abuses;
    }

    public void setAbuses(List<Abuse> abuses) {
        this.abuses = abuses;
    }

    public CUSTOMER_SHOPPING_LEVEL getLevel() {
        return level;
    }

    public void setLevel(CUSTOMER_SHOPPING_LEVEL level) {
        this.level = level;
    }

    public String getOtherSalePlatform() {
        return otherSalePlatform;
    }

    public void setOtherSalePlatform(String otherSalePlatform) {
        this.otherSalePlatform = otherSalePlatform;
    }

    public SHOP_CATEGORY getCategory() {
        return category;
    }

    public void setCategory(SHOP_CATEGORY category) {
        this.category = category;
    }

    public USAGE_TYPE getUsageType() {
        return usageType;
    }

    public void setUsageType(USAGE_TYPE usageType) {
        this.usageType = usageType;
    }

    public String getCurrency() {
        return currency;
    }

    public void setCurrency(String currency) {
        this.currency = currency;
    }

    public String getCustomerId() {
        return customerId;
    }

    public void setCustomerId(String customerId) {
        this.customerId = customerId;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("customerId", customerId)
                .with("image", image)
                .with("favicon", favicon)
                .with("splash", splash)
                .with("name", name)
                .with("email", email)
                .with("description", description)
                .with("maintenance", maintenance)
                .with("active", active)
                .with("delivery", delivery)
                .with("addressId", addressId)
                .with("subscriptionIds", subscriptionIds)
                .with("abuseIds", abuseIds)
                .with("language", language)
                .with("domain", domain)
                .with("currency", currency)
                .with("storeLinks", storeLinks)
                .with("socialLinks", socialLinks)
                .with("lightTheme", lightTheme)
                .with("darkTheme", darkTheme)
                .with("level", level)
                .with("otherSalePlatform", otherSalePlatform)
                .with("category", category)
                .with("usageType", usageType)
                .with("storesData", storesData)
                .with("hours", hours)
                .with("localDomain", localDomain);
    }

    public Set<JobHour> getHours() {
        return hours;
    }

    public void setHours(Set<JobHour> hours) {
        this.hours = hours;
    }

    public StoresData getStoresData() {
        return storesData;
    }

    public void setStoresData(StoresData storesData) {
        this.storesData = storesData;
    }

    public void validateShopAvailabilityForPublicShop(Shop shop) throws ShopDataUnauthorizeException {
        if (shop == null) {
            throw new ShopDataUnauthorizeException("La boutique n'existe pas.");
        }
        if (!shop.getIsActive()) {
            throw new ShopDataUnauthorizeException("La boutique n'est pas active.");
        }
        if (shop.getMaintenance() != null && shop.getMaintenance()) {
            throw new ShopDataUnauthorizeException("La boutique est en maintenance.");
        }
    }

    // Optionnel : Redéfinir toString, hashCode, equals selon les besoins
}


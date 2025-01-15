package com.neiba.tech.data.models;

/**
 * ### Offer : BaseEntity
 * *[i]**  Plans de facturation configurés par l'administrateur
 * <p>
 * type: @OfferType
 * image: String (Url du logo - 512x512)
 * name: LocalizedString (Nom de l'offre)
 * description: LocalizedString (Description de l'offre, contient du Markdown et du code liquidjs)
 * features: @Feature[] (les Options de l'offre)
 * applyOnExistingSubscriptions: Boolean (Les changements sont-t-il appliqués au souscriptions existantes ?)
 * duration: int (Duree en heures)
 * price: Price (prix de l'offre)
 * subscriptions: List<@Subscription>
 * start: DateTime (Debut de l'activation de l'offre)
 * end: DateTime (Fin de l'activation de l'offre)
 * public : Boolean (Offre visible en dehors de l'admin?)
 */


import com.neiba.tech.core.annotations.ReqlMultipleJoin;
import com.neiba.tech.core.annotations.ReqlSingleJoin;
import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.LocalizedString;
import com.neiba.tech.data.Price;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.Map;

@RethinkTable(tableName = "offers", singleMediaField = "image")
public class Offer extends BaseEntityModel {

    public static String OFFER_FREE = "0x4F464645525F46524545";
    public static String OFFER_BASIC = "0x4F464645525F4241534943";
    private String code;
    private String typeId;
    private String image;
    private LocalizedString name;
    private LocalizedString description;

    // si le type de l'offre est en time alours la valeur du quota correspond à la durée de l'offre
    private Map<String, Integer> featuresQuota; // si le type d'offre est quota, on a besoin de savoir le quota de chaque option
    private List<String> featuresIds;
    private Boolean applyOnExistingSubscriptions;
    private Integer durationInDays;
    private Price price;
    private OffsetDateTime start;
    private OffsetDateTime end;
    private Boolean isPublic;

    @ReqlMultipleJoin(joinColumn = "featuresIds", joinEntity = Feature.class)
    private List<Feature> features;

    @ReqlSingleJoin(joinColumn = "typeId")
    private OfferType type;


    public Offer() {
    }

    public Offer(String code,String typeId, String image, LocalizedString name, LocalizedString description, Map<String, Integer> featuresQuota, List<String> featuresIds, Boolean applyOnExistingSubscriptions, Integer durationInDays, Price price, OffsetDateTime start, OffsetDateTime end, Boolean isPublic, List<Feature> features, OfferType type) {
        this.code = code;
        this.typeId = typeId;
        this.image = image;
        this.name = name;
        this.description = description;
        this.featuresQuota = featuresQuota;
        this.featuresIds = featuresIds;
        this.applyOnExistingSubscriptions = applyOnExistingSubscriptions;
        this.durationInDays = durationInDays;
        this.price = price;
        this.start = start;
        this.end = end;
        this.isPublic = isPublic;
        this.features = features;
        this.type = type;
    }

    public String getTypeId() {
        return typeId;
    }

    public void setTypeId(String typeId) {
        this.typeId = typeId;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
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

    public Map<String, Integer> getFeaturesQuota() {
        return featuresQuota;
    }

    public void setFeaturesQuota(Map<String, Integer> featuresQuota) {
        this.featuresQuota = featuresQuota;
    }

    public List<String> getFeaturesIds() {
        return featuresIds;
    }

    public void setFeaturesIds(List<String> featuresIds) {
        this.featuresIds = featuresIds;
    }

    public Boolean getApplyOnExistingSubscriptions() {
        return applyOnExistingSubscriptions;
    }

    public void setApplyOnExistingSubscriptions(Boolean applyOnExistingSubscriptions) {
        this.applyOnExistingSubscriptions = applyOnExistingSubscriptions;
    }

    public Integer getDurationInDays() {
        return durationInDays;
    }

    public void setDurationInDays(Integer durationInDays) {
        this.durationInDays = durationInDays;
    }

    public Price getPrice() {
        return price;
    }

    public void setPrice(Price price) {
        this.price = price;
    }

    public OffsetDateTime getStart() {
        return start;
    }

    public void setStart(OffsetDateTime start) {
        this.start = start;
    }

    public OffsetDateTime getEnd() {
        return end;
    }

    public void setEnd(OffsetDateTime end) {
        this.end = end;
    }

    public Boolean getPublic() {
        return isPublic;
    }

    public void setPublic(Boolean aPublic) {
        isPublic = aPublic;
    }

    public List<Feature> getFeatures() {
        return features;
    }

    public void setFeatures(List<Feature> features) {
        this.features = features;
    }

    public OfferType getType() {
        return type;
    }

    public void setType(OfferType type) {
        this.type = type;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("code", code)
                .with("typeId", typeId)
                .with("image", image)
                .with("name", name)
                .with("description", description)
                .with("featuresQuota", featuresQuota)
                .with("featuresIds", featuresIds)
                .with("applyOnExistingSubscriptions", applyOnExistingSubscriptions)
                .with("durationInDays", durationInDays)
                .with("price", price)
                .with("start", start)
                .with("end", end)
                .with("isPublic", isPublic);
    }
}
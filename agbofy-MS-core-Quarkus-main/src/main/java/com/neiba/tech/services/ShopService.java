package com.neiba.tech.services;

import com.neiba.tech.core.consts.OFFER;
import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.OfferType;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.data.models.Subscription;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.jetbrains.annotations.NotNull;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.stream.Collectors;


@ApplicationScoped
public class ShopService extends BaseCrudService<Shop> {

    @Inject
    OfferTypeService offerTypeService;
    @Inject
    SubscriptionService subscriptionService;

    public ShopService() {
        super(Shop.class);
    }

    @NotNull
    public String generateLocalDomainName(String shopName) {
        // generate local domain
        String domain = shopName.toLowerCase().replaceAll("\\s+", "-");

        // check is already exist
        List<Shop> shops = getAllWithFilterColumn("localDomain", domain);

        if (shops != null && !shops.isEmpty()) {
            domain = domain + "-" + shops.size();
        }
        return domain;
    }

    public boolean haveAValidSubscription(Shop shop) {
        List<OfferType> offerTypes = offerTypeService.getAllActive("", 10, 1).getItems();

        return shop.getSubscriptions().stream().anyMatch(
                subscription ->
                        !(subscription.getOffer().getCode().equals(OFFER.FREEMIUM))
                                && (offerTypes.stream()
                                .filter(offerType -> offerType.getId().equals(subscription.getOffer().getTypeId()))
                                .findFirst()
                                .get()
                                .getCode()
                                .equals(OFFER.TIME_TYPE)
                                &&
                                subscription.getEnd() != null
                                &&
                                subscription.getEnd().isAfter(OffsetDateTime.now())
                        )
        );
    }

    public boolean haveAFreemiumSubscription(Shop shop) {
        List<OfferType> offerTypes = offerTypeService.getAllActive("", 10, 1).getItems();
        if (shop.getSubscriptions() == null || shop.getSubscriptions().isEmpty())
            return false;
        return shop.getSubscriptions().stream().anyMatch(
                subscription -> subscription.getOffer().getCode().equals(OFFER.FREEMIUM)
        );
    }

    public List<Subscription> getSubscriptions(String id) {
        return subscriptionService.getAllWithFilterColumn("shopId", id);
    }

    public List<Subscription> getAvailableSubscriptions(Shop shop) {
        shop.setSubscriptions(this.getSubscriptions(shop.getId()));
        if (shop.getSubscriptions() == null || shop.getSubscriptions().isEmpty())
            return null;
        return shop.getSubscriptions().stream().filter(
                subscription -> subscription.getEnd() == null || subscription.getEnd().isAfter(OffsetDateTime.now())
        ).collect(Collectors.toList());
    }
}
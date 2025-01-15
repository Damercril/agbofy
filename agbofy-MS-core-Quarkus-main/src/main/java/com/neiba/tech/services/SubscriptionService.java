package com.neiba.tech.services;

import com.neiba.tech.core.exceptions.SubscriptionException;
import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.models.*;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;


@ApplicationScoped
public class SubscriptionService extends BaseCrudService<Subscription> {

    @Inject
    NotificationService notificationService;
    @Inject
    ShopService shopService;

    public SubscriptionService() {
        super(Subscription.class);
    }

    public Subscription createNewSubscription(Shop shop, User customer, Offer offer, Payment payment) throws Exception {

        boolean newSubscription = true;
        Subscription _subscription = new Subscription();

        _subscription.setPrice(offer.getPrice());
        _subscription.setOfferId(offer.getId());
        _subscription.setShopId(shop.getId());
        _subscription.setPaymentId(payment.getId());
        _subscription.setFeaturesIds(offer.getFeaturesIds());
        _subscription.setFeaturesQuotas(offer.getFeaturesQuota());

        if (_subscription.getFeaturesQuotas() == null || _subscription.getFeaturesQuotas().isEmpty()) {
            _subscription.setFeaturesQuotas(
                    offer.getFeaturesIds().stream()
                            .distinct() // Supprime les doublons
                            .collect(Collectors.toMap(featureId -> featureId, featureId -> {
                                if (offer.getTypeId().equals(OfferType.OFFER_NUMBER_OF_USE)) {
                                    return -1;
                                } else {
                                    return offer.getDurationInDays();
                                }
                            }))
            );
        }

        _subscription.setStart(OffsetDateTime.now());
        _subscription.setEnd(offer.getDurationInDays() != null ? _subscription.getStart().plusDays(offer.getDurationInDays()) : null);


        List<Subscription> subscriptions = shopService.getSubscriptions(shop.getId());

        if (subscriptions != null && !subscriptions.isEmpty()) {

            if (offer.getId().equals(Offer.OFFER_FREE)) {
                List<Subscription> freeSubscriptions = subscriptions.stream().filter(subscription -> subscription.getOfferId().equals(Offer.OFFER_FREE)).collect(Collectors.toList());

                if (!freeSubscriptions.isEmpty()) {
                    // tester s'il existe une souscription gratuite en cours
                    boolean hasActiveFreeSubscription = freeSubscriptions.stream().anyMatch(subscription -> subscription.getEnd() == null ||
                            subscription.getEnd().isAfter(OffsetDateTime.now()));
                    if (hasActiveFreeSubscription) {
                        throw new SubscriptionException("Vous avez déjà une souscription gratuite en cours", 800);
                    }
                }
            }
        }

        // check already have the same subscription on the same offer
        if (subscriptions != null && !subscriptions.isEmpty()) {
            boolean hasActiveSubscription = subscriptions.stream().anyMatch(subscription -> subscription.getOfferId().equals(offer.getId()) && (subscription.getEnd() == null || subscription.getEnd().isAfter(OffsetDateTime.now())));
            if (hasActiveSubscription) {
                newSubscription = false;
                _subscription = subscriptions.stream().filter(subscription -> subscription.getOfferId().equals(offer.getId()) && (subscription.getEnd() == null || subscription.getEnd().isAfter(OffsetDateTime.now()))).findFirst().get();
                // check budget and add to the current subscription

                // complete quota
                if (offer.getTypeId().equals(OfferType.OFFER_NUMBER_OF_USE)) {
                    Subscription final_subscription = _subscription;
                    for (Map.Entry<String, Integer> entry : _subscription.getFeaturesQuotas().entrySet()) {
                        String featureId = entry.getKey();
                        Integer quota = entry.getValue();
                        if (quota != -1) {
                            final_subscription.getFeaturesQuotas().put(featureId, quota + offer.getFeaturesQuota().get(featureId));
                        }
                    }
                    _subscription = final_subscription;

                } else {
                    Subscription final_subscription1 = _subscription;
                    for (Map.Entry<String, Integer> entry : _subscription.getFeaturesQuotas().entrySet()) {
                        String featureId = entry.getKey();
                        Integer quota = entry.getValue();
                        _subscription.getFeaturesQuotas().put(featureId, quota + offer.getDurationInDays());
                    }
                    _subscription = final_subscription1;
                    _subscription.setEnd(_subscription.getEnd().plusDays(offer.getDurationInDays()));
                }
            }
        }

        if (newSubscription) {
            String _sId = super.createOne(_subscription);
            List<String> _idsSubscriptions = shop.getSubscriptionIds() == null || shop.getSubscriptionIds().isEmpty() ? new ArrayList<>() : shop.getSubscriptionIds();
            _idsSubscriptions.add(_sId);
            shop.setSubscriptionIds(_idsSubscriptions);
            shopService.updateEntity(shop);
        } else
            super.updateEntity(_subscription);


        notificationService.notifyNewSubscription(offer, shop, customer);

        return _subscription;
    }
}
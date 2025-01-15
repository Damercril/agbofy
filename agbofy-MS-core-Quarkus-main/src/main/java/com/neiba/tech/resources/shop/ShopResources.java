package com.neiba.tech.resources.shop;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.commons.Utilities;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.config.FOLDERS;
import com.neiba.tech.core.consts.OFFER;
import com.neiba.tech.core.features.shop.IShopManageFeature;
import com.neiba.tech.data.*;
import com.neiba.tech.data.enums.LANGUAGE;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.enums.REQUEST_STATUS;
import com.neiba.tech.data.models.*;
import com.neiba.tech.data.request.shop.OpenHoursRequest;
import com.neiba.tech.data.request.shop.PublishAppRequestBody;
import com.neiba.tech.data.request.shop.ShopCreationFormRequest;
import com.neiba.tech.data.request.shop.ShopHoursRequest;
import com.neiba.tech.services.*;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claim;
import org.eclipse.microprofile.jwt.Claims;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import java.time.LocalDateTime;
import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.concurrent.CompletableFuture;


@Default
@Path("shop/manage")
@RequestScoped
@Tag(name = "Shop Management", description = "Gestion des boutiques ( creation, modification, suppression ) par les marchands")
public class ShopResources implements IShopManageFeature {

    @Inject
    ShopService shopService;
    @Inject
    SubscriptionService subscriptionService;
    @Inject
    PaymentService paymentService;
    @Inject
    PublishAppRequestService publishAppRequestService;
    @Inject
    AddressService addressService;
    @Inject
    OfferService offerService;

    @Inject
    OrderService orderService;
    @Inject
    ArticleService articleService;
    @Inject
    ArticleCategoryService articleCategoryService;
    @Inject
    DeliveryManService deliveryManService;

    @Inject
    AppConfig appConfig;

    @Inject
    NotificationService notificationService;
    @Inject
    CloudFileService cloudFileService;

    @Inject
    UserService userService;

    @Inject
    Validator validator;
    @Inject
    @Claim(standard = Claims.kid)
    String customerId;

    @Inject
    @Claim("shopId")
    String shopId;


    @Override
    @RolesAllowed({"Customer"})
    public Response getNotifications(Integer limit, Integer page, String filter, String orderBy, String orderType) {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            page = page == null ? 1 : page;
            limit = limit == null ? 100 : limit;
            filter = filter == null ? "" : filter;
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(notificationService.getAllWithFilterColumn("receiverId", shopId, shopId, limit, page, orderBy, orderType));
            response.setStatusMessage("Notifications récupérées avec succès");
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération des notifications");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response publishApp(PublishAppRequestBody body) {
        ApiResponse<Object> response = new ApiResponse<>();
        try {

            Shop shop = shopService.getEntity(shopId);


            // check available subscription for this shop

            List<Subscription> availableSubscriptions = shopService.getAvailableSubscriptions(shop);

            if (availableSubscriptions == null || availableSubscriptions.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Aucun abonnement disponible pour cette boutique");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }


            StoresData storesData = shop.getStoresData();
            if (shop.getStoresData() == null) {
                storesData = new StoresData();
            }

            storesData.setGooglePlayShortDescription(new LocalizedString(LANGUAGE.FR, body.briefDescription == null ? "" : body.briefDescription));
            storesData.setGooglePlayFullDescription(new LocalizedString(LANGUAGE.FR, body.description == null ? "" : body.description));
            storesData.setGooglePlayTitle(new LocalizedString(LANGUAGE.FR, body.title == null ? "" : body.title));
            storesData.setGooglePlayKeywords(new ArrayList<>());
            storesData.setGooglePlayAppCategory("SHOPPING");
            storesData.setAndroidPackageName(shop.getLocalDomain());

            if (body.logo != null) {
                storesData.setLogoUrl(cloudFileService.extractImage(body.logo, FOLDERS.SHOP));
            }
            if (body.cover != null) {
                storesData.setPresentationCoverUrl(cloudFileService.extractImage(body.cover, FOLDERS.SHOP));
            }

            // apple data
            shop.setStoresData(storesData);
            shopService.updateEntity(shop);


            String logoUrl = storesData.getLogoUrl() != null ? storesData.getLogoUrl() : shop.getImage();


            PublishAppRequest publishAppRequest = new PublishAppRequest();


            publishAppRequest.setShopId(shop.getId());
            publishAppRequest.setAppName(shop.getName().getDefault());
            publishAppRequest.setComment(body.comment);
            publishAppRequest.setAppVersion("1.0.0");
            publishAppRequest.setAppVersionCode("1");
            publishAppRequest.setCustomerId(customerId);
            publishAppRequest.setDarkTheme(shop.getDarkTheme());
            publishAppRequest.setLightTheme(shop.getLightTheme());
            publishAppRequest.setLanguage(shop.getLanguage());
            publishAppRequest.setAppLongDescription(body.description);
            publishAppRequest.setAppShortDescription(body.briefDescription);
            publishAppRequest.setAppIcon(logoUrl);
            publishAppRequest.setRequestStatus(REQUEST_STATUS.PENDING);

            publishAppRequest.setId(publishAppRequestService.createOne(publishAppRequest));

            String adminReceiveMessage = (logoUrl == null ? "" : logoUrl) + " \nLe marchand *" + shop.getName().getDefault() + "* a soumis une demande de publication de son application.\n L'ID de sa demande est " + publishAppRequest.getId() + ".\n Veuillez vérifier et approuver ou rejeter la demande.";

            CompletableFuture.supplyAsync(() -> {

                notificationService.publishSlackMessage(adminReceiveMessage);
                return null;
            });

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(publishAppRequest);
            response.setStatusMessage("Statistiques récupérées avec succès");

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de de votre demande de publication");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response createShop(ShopCreationFormRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            Map<String, Set> violations = new ValidatorFactory<ShopCreationFormRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            User user = userService.getEntity(customerId);

            if (user == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Le marchand n'existe pas");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            Shop shop = new Shop();
            shop.setCustomerId(user.getId());

            String domain = shopService.generateLocalDomainName(body.name);
            shop.setLocalDomain(domain);
            shop.setName(new LocalizedString(LANGUAGE.FR, body.name));
            shop.setDescription(new LocalizedString(LANGUAGE.FR, body.about));
            shop.setUsageType(body.usageType);
            shop.setCategory(body.category);
            shop.setLevel(body.level);
            shop.setOtherSalePlatform(body.otherSalePlatform);
            shop.setCurrency(body.currency);

            // socialLinks : format valide nom du reseau social| le lien
            if (body.socialLinks != null && !body.socialLinks.isEmpty()) {
                Map<String, String> socialLinks = new HashMap<>();
                for (String socialLink : body.socialLinks) {
                    String[] split = socialLink.split("\\|");
                    if (split.length == 2) socialLinks.put(split[0], split[1]);
                }
                shop.setSocialLinks(socialLinks);
            }

            // format valide nom du store| le lien : ex: amazon|https://amazon.com/monlien, jumia|https://jumia.com/monlien

            if (body.storeLinks != null && !body.storeLinks.isEmpty()) {
                Map<String, String> storeLinks = new HashMap<>();
                for (String storeLink : body.storeLinks) {
                    String[] split = storeLink.split("\\|");
                    if (split.length == 2) storeLinks.put(split[0], split[1]);
                }
                shop.setStoreLinks(storeLinks);
            }

            // les themes
            Splash splash = new Splash();
            splash.setText(body.splashColorText);
            splash.setSurface(body.splashColorSurface);
            splash.setCopyRight(new LocalizedString(LANGUAGE.FR, body.copyRightText));

            if (body.splashScreenImage != null) {
                splash.setImage(cloudFileService.extractImage(body.splashScreenImage, FOLDERS.SHOP));
            }

            shop.setSplash(splash);

            Theme lightTheme = new Theme();
            lightTheme.setPrimary(new ThemeItem(body.lightPrimaryColorText, body.lightPrimaryColorSurface));
            lightTheme.setSecondary(new ThemeItem(body.lightSecondaryColorText, body.lightSecondaryColorSurface));
            lightTheme.setTernary(new ThemeItem(body.lightTernaryColorText, body.lightTernaryColorSurface));
            lightTheme.setError(new ThemeItem(body.lightErrorColorText, body.lightErrorColorSurface));
            shop.setLightTheme(lightTheme);

            Theme darkTheme = new Theme();
            darkTheme.setPrimary(new ThemeItem(body.darkPrimaryColorText, body.darkPrimaryColorSurface));
            darkTheme.setSecondary(new ThemeItem(body.darkSecondaryColorText, body.darkSecondaryColorSurface));
            darkTheme.setTernary(new ThemeItem(body.darkTernaryColorText, body.darkTernaryColorSurface));
            darkTheme.setError(new ThemeItem(body.darkErrorColorText, body.darkErrorColorSurface));
            shop.setDarkTheme(darkTheme);

            // les images

            if (body.faviconImage != null) {
                shop.setFavicon(cloudFileService.extractImage(body.faviconImage, FOLDERS.SHOP));
            }

            if (body.logoImage != null) {
                shop.setImage(cloudFileService.extractImage(body.logoImage, FOLDERS.SHOP));
            }

            Address address = new Address();

            PositionGPS position = new PositionGPS();
            position.setLng(body.longitude);
            position.setLat(body.latitude);
            address.setPosition(position);

            List<String> phones = new ArrayList<>();
            if (body.phone != null && !body.phone.isEmpty()) phones.add(body.phone);
            address.setTelephone(phones);
            address.setId(addressService.createOne(address));

            shop.setAddressId(address.getId());

            shopService.createOne(shop);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(shop);
            response.setStatusMessage("Boutique créée avec succès");

        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la création de la boutique");
        }
        return Response.status(200).entity(response).build();
    }


    @Override
    public Response deleteShop(String id) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            shopService.deleteOne(id);
            response.setData(id);
            response.setStatusMessage("Boutique supprimée avec succès");
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la suppression de la boutique");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response updateShop(String id, ShopCreationFormRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            Map<String, Set> violations = new ValidatorFactory<ShopCreationFormRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            Shop shop = shopService.getEntity(id);

            if (shop == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("La boutique n'existe pas");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            shop.setName(new LocalizedString(LANGUAGE.FR, body.name));
            shop.setDescription(new LocalizedString(LANGUAGE.FR, body.about));
            shop.setUsageType(body.usageType);
            shop.setCategory(body.category);
            shop.setLevel(body.level);
            shop.setOtherSalePlatform(body.otherSalePlatform);
            shop.setCurrency(body.currency);
            shop.setEmail(body.email);

            // socialLinks : format valide nom du reseau social| le lien
            if (body.socialLinks != null && !body.socialLinks.isEmpty()) {
                Map<String, String> socialLinks = new HashMap<>();
                for (String socialLink : body.socialLinks) {
                    String[] split = socialLink.split("\\|");
                    if (split.length == 2) socialLinks.put(split[0], split[1]);
                }
                shop.setSocialLinks(socialLinks);
            }

            // format valide nom du store| le lien : ex: amazon|https://amazon.com/monlien, jumia|https://jumia.com/monlien

            if (body.storeLinks != null && !body.storeLinks.isEmpty()) {
                Map<String, String> storeLinks = new HashMap<>();
                for (String storeLink : body.storeLinks) {
                    String[] split = storeLink.split("\\|");
                    if (split.length == 2) storeLinks.put(split[0], split[1]);
                }
                shop.setStoreLinks(storeLinks);
            }

            // les themes
            Splash splash = shop.getSplash();
            if (splash == null) {
                splash = new Splash();
            }
            splash.setText(body.splashColorText);
            splash.setSurface(body.splashColorSurface);
            splash.setCopyRight(new LocalizedString(LANGUAGE.FR, body.copyRightText));

            if (body.splashScreenImage != null) {
                splash.setImage(cloudFileService.extractImage(body.splashScreenImage, FOLDERS.SHOP));
            }
            shop.setSplash(splash);

            Theme lightTheme = shop.getLightTheme();
            if (lightTheme == null) {
                lightTheme = new Theme();
            }
            lightTheme.setPrimary(new ThemeItem(body.lightPrimaryColorText, body.lightPrimaryColorSurface));
            lightTheme.setSecondary(new ThemeItem(body.lightSecondaryColorText, body.lightSecondaryColorSurface));
            lightTheme.setTernary(new ThemeItem(body.lightTernaryColorText, body.lightTernaryColorSurface));
            lightTheme.setError(new ThemeItem(body.lightErrorColorText, body.lightErrorColorSurface));
            shop.setLightTheme(lightTheme);

            Theme darkTheme = shop.getDarkTheme();
            if (darkTheme == null) {
                darkTheme = new Theme();
            }
            darkTheme.setPrimary(new ThemeItem(body.darkPrimaryColorText, body.darkPrimaryColorSurface));
            darkTheme.setSecondary(new ThemeItem(body.darkSecondaryColorText, body.darkSecondaryColorSurface));
            darkTheme.setTernary(new ThemeItem(body.darkTernaryColorText, body.darkTernaryColorSurface));
            darkTheme.setError(new ThemeItem(body.darkErrorColorText, body.darkErrorColorSurface));
            shop.setDarkTheme(darkTheme);

            // les images
            try {

                if (body.faviconImage != null) {
                    shop.setFavicon(cloudFileService.extractImage(body.faviconImage, FOLDERS.SHOP));
                }
                if (body.logoImage != null) {
                    shop.setImage(cloudFileService.extractImage(body.logoImage, FOLDERS.SHOP));
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            Address address = shop.getAddress();

            PositionGPS position = new PositionGPS();
            position.setLng(body.longitude);
            position.setLat(body.latitude);
            address.setPosition(position);

            List<String> phones = address.getTelephone();
            phones = phones == null ? new ArrayList<>() : phones;

            if (body.phone != null && !body.phone.isEmpty()) {
                phones = Collections.singletonList(body.phone);
            }
            address.setTelephone(phones);
            addressService.updateEntity(address);

            shop.setAddressId(address.getId());
            shop.setMaintenance(body.maintenanceMode != null && body.maintenanceMode == 1);
            shopService.updateEntity(shop);

            notificationService.notifyShopItemChange("SHOP_UPDATE", shopId, shopId);

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(shop);
            response.setStatusMessage("Boutique mise à jour avec succès");

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la mise à jour de la boutique");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response updateShopHours(String id, ShopHoursRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);

            // validate request
            Map<String, Set> violations = new ValidatorFactory<ShopHoursRequest>(validator).validateModel(body);
            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }


            Shop shop = shopService.getEntity(shopId);


            if (shop == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("La boutique n'existe pas");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }


            //
            Set<JobHour> hours = shop.getHours();
            if (hours == null) {
                hours = new HashSet<>();
            }

            for (int i = 0; i < body.openHours.size(); i++) {
                OpenHoursRequest openHoursRequest = body.openHours.get(i);
                JobHour jobHour = new JobHour();
                jobHour.setDay(openHoursRequest.dayIndex);

                if (openHoursRequest.times == null) {
                    continue;
                }
                if (openHoursRequest.times.startHour != null && openHoursRequest.times.startMinute != null) {
                    String openTime = openHoursRequest.times.startHour + ":" + openHoursRequest.times.startMinute;
                    jobHour.setOpen(openTime);
                }
                if (openHoursRequest.times.endHour != null && openHoursRequest.times.endMinute != null) {
                    String closeTime = openHoursRequest.times.endHour + ":" + openHoursRequest.times.endMinute;
                    jobHour.setClose(closeTime);
                }

                hours.add(jobHour);

            }

            shop.setHours(hours);
            shopService.updateEntity(shop);

            shopService.updateEntity(shop);

            response.setData(shop);
            response.setStatusMessage("Boutique récupérée avec succès");
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la boutique");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response getInfos() {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            Shop shop = shopService.getEntity(shopId);

            shop.setSubscriptions(shopService.getSubscriptions(shopId));

            response.setData(shop);
            response.setStatusMessage("Boutique récupérée avec succès");
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération de la boutique");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response getStats(String startDate, String endDate) {
        ApiResponse<Object> response = new ApiResponse<>();
        try {

            Shop shop = shopService.getEntity(shopId);

            OffsetDateTime start = null;
            OffsetDateTime end = null;
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm:ss.SSSSSS");


            if (startDate != null && !startDate.isEmpty()) {
                // string format is Iso8601
                LocalDateTime dateTime = LocalDateTime.parse(startDate, formatter);
                start = OffsetDateTime.of(dateTime, OffsetDateTime.now().getOffset());
            }

            if (endDate != null && !endDate.isEmpty()) {
                // string format is Iso8601
                LocalDateTime dateTime = LocalDateTime.parse(endDate, formatter);
                end = OffsetDateTime.of(dateTime, OffsetDateTime.now().getOffset());
            }

            String[] columns = new String[]{"shopId"};
            Object[] values = new String[]{shopId};

            Map<String, Object> stats = new HashMap<>();

            List<Order> orders = orderService.allForPropsBetweenDates(start, end, "shopId", shopId);
            orders = orders == null ? new ArrayList<>() : orders;

            Long articleSold = orders.stream().filter(order -> order.getStatus() == ORDER_STATUS.DELIVERED).mapToLong(order -> order.getArticlesCartList() == null ? 0L : order.getArticlesCartList().stream().mapToLong(item -> item == null || item.getQuantity() == null ? 0L : item.getQuantity()).sum()).sum();
            stats.put("totalArticlesSold", articleSold);
            stats.put("totalOrders", orderService.countForPropsBetweenDates(start, end, columns, values));
            stats.put("totalArticles", articleService.countForPropsBetweenDates(start, end, columns, values));
            stats.put("totalArticlesCategories", articleCategoryService.countForPropsBetweenDates(start, end, columns, values));

            stats.put("deliveryMen", deliveryManService.countForPropsBetweenDates(start, end, columns, values));


            stats.put("totalDeliveredOrders", orderService.countForPropsBetweenDates(start, end, new String[]{"shopId", "status"}, new String[]{shopId, "DELIVERED"}));
            stats.put("totalCanceledOrders", orderService.countForPropsBetweenDates(start, end, new String[]{"shopId", "status"}, new String[]{shopId, "CANCEL"}));
            stats.put("totalDeliveriesInProgress", orderService.countForPropsBetweenDates(start, end, new String[]{"shopId", "status"}, new String[]{shopId, "ONGOING"}));
            stats.put("totalDeliveriesNews", orderService.countForPropsBetweenDates(start, end, new String[]{"shopId", "status"}, new String[]{shopId, "CREATED"}));

            stats.put("orderGroupingByDate", orderService.countGroupingByProp(start, end, "createdAt", columns, values));
            stats.put("articlesGroupingByDate", articleService.countGroupingByProp(start, end, "createdAt", columns, values));
            stats.put("categoriesGroupingByDate", articleCategoryService.countGroupingByProp(start, end, "createdAt", columns, values));
            stats.put("deliveryMenGroupingByDate", deliveryManService.countGroupingByProp(start, end, "createdAt", columns, values));
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setData(stats);
            response.setStatusMessage("Statistiques récupérées avec succès");
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération des statistiques");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response initSubscription(String offerId) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            // validation
            Shop shop = shopService.getEntity(shopId);
            if (shop == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cette boutique n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            User user = userService.getEntity(customerId);

            if (user == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cet utilisateur n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            if (!shop.getCustomerId().equals(customerId)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cette boutique ne vous appartient pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }


            // check shop have a valid subscription

            if (shop.getSubscriptions() != null) {
                // check if subscription is valid
                if (shopService.haveAValidSubscription(shop)) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Vous avez déjà au moins une souscription valide pour cette boutique.");
                    response.setStatusMessage("VALID_SUBSCRIPTION_EXIST");
                    return Response.status(200).entity(response).build();
                }
            }


            // init CinetPay OP

            Offer offer = offerService.getEntity(offerId);

            if (offer == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Cette offre n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }
            Subscription subscription = null;

            if (offer.getCode().equals(OFFER.FREEMIUM)) {
                // init freemium subscription
                if (shopService.haveAFreemiumSubscription(shop)) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Vous avez déjà une souscription freemium pour cette boutique.");
                    response.setStatusMessage("FREEMIUM_SUBSCRIPTION_EXIST");
                    return Response.status(200).entity(response).build();
                } else {
                    subscription = new Subscription();
                }

            } else if (offer.getPrice() == null || offer.getPrice().getPrice() == 0) {
                subscription = new Subscription();
            }
            if (subscription != null) {

                subscription.setStart(OffsetDateTime.now());
                subscription.setEnd(offer.getDurationInDays() == null ? null : OffsetDateTime.now().plusDays(offer.getDurationInDays()));
                subscription.setShopId(shopId);
                subscription.setOfferId(offerId);
                subscription.setOffer(offer);
                subscription.setPrice(offer.getPrice());
                subscription.setFeaturesIds(offer.getFeaturesIds());

                subscription.setId(subscriptionService.createOne(subscription));

                List<String> subscriptionsIds = shop.getSubscriptionIds() == null ? new ArrayList<>() : shop.getSubscriptionIds();
                subscriptionsIds.add(subscription.getId());
                shop.setSubscriptionIds(subscriptionsIds);
                shopService.updateEntity(shop);

                notificationService.notifyNewSubscription(offer, shop, user);

                response.setData(subscription);
                response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
                response.setStatusMessage("Connexion réussie.");
            } else {
                String transactionId = Utilities.generateOperationCode(6);
                response.setStatusCode(HttpContextStatus.PAYMENT_INITIALIZED);
                response.setStatusMessage("Paiement initialisé.");


                Payment payment = new Payment();
                payment.setAmount(offer.getPrice().getPrice());
                payment.setCurrency("XOF");
                payment.setGateway("CINETPAY");
                payment.setInternalId(transactionId + "#" + shopId + "#" + offerId + "#" + customerId);

                payment.setId(paymentService.createOne(payment));

                Map<String, Object> data = Map.of(
                        "site_id", appConfig.paymentGateway().siteId(),
                        "apikey", appConfig.paymentGateway().apiKey(),
                        "notify_url", appConfig.api().base_link() + "callback/payment-notify",
                        "transaction_id", payment.getId(),
                        "amount", payment.getAmount(),
                        "currency", payment.getCurrency()
                );
                response.setData(data);

                return Response.status(200).entity(response).build();
            }


            return Response.status(200).entity(response).build();

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la demande de changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }
}

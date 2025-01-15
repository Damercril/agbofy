package com.neiba.tech.services;

import com.google.firebase.messaging.FirebaseMessagingException;
import com.neiba.tech.StartWebSocket;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.features.BaseCrudService;
import com.neiba.tech.data.Pagination;
import com.neiba.tech.data.enums.ORDER_EVENT;
import com.neiba.tech.data.enums.ORDER_STATUS;
import com.neiba.tech.data.models.*;
import com.neiba.tech.services.notifications.CloudMessage;
import com.neiba.tech.services.notifications.EmailNotificationService;
import com.neiba.tech.services.notifications.FirebaseService;
import com.neiba.tech.services.notifications.SMSNotificationService;
import com.rethinkdb.gen.ast.Filter;
import com.rethinkdb.gen.ast.ReqlExpr;
import com.rethinkdb.net.Connection;
import com.rethinkdb.net.Result;
import com.slack.api.Slack;
import com.slack.api.methods.SlackApiException;
import io.quarkus.mailer.Mail;
import io.quarkus.mailer.reactive.ReactiveMailer;
import io.quarkus.qute.Location;
import io.quarkus.qute.Template;
import io.quarkus.runtime.configuration.ProfileManager;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import org.jose4j.json.internal.json_simple.JSONObject;

import java.io.IOException;
import java.util.*;
import java.util.concurrent.CompletableFuture;

@ApplicationScoped
public class NotificationService extends BaseCrudService<Notification> {


    public static final String SLACK_CHANNEL = "support";
    @Location("confirm_account_email")
    Template confirmAccountEmail;
    @Location("reset_password")
    Template resetPassword;
    @Location("one_time_password_email")
    Template oneTimePasswordEmail;
    @Location("welcome_shop_email")
    Template welcomeShopEmail;


    @Inject
    ReactiveMailer reactiveMailer;
    @Inject
    SMSNotificationService smsNotificationService;
    @Inject
    AppConfig appConfig;
    @Inject
    DeviceService deviceService;
    @Inject
    FirebaseService firebaseService;

    @Inject
    EmailNotificationService emailNotificationService;


    public NotificationService() {
        super(Notification.class);
    }


    public Pagination<Object> getAllWithFilterColumn(String filterColumn, String columValue, String shopId, Integer limit, Integer page, String orderBy, String orderType) {
        Pagination<Object> res = new Pagination<>();
        try (Connection cn = connectionService.getConnection()) {
            Filter query = buildQuery("", "*", false);

            query = query
                    .filter(
                            doc ->
                                    doc.g(filterColumn)
                                            .eq(
                                                    columValue
                                            )
                    );
            //query = query.filter(doc -> doc.g("receiverId").eq(shopId));
            boolean orderAply = false;
            ReqlExpr expr = query;
            if (orderBy != null && !orderBy.isEmpty()) {
                if (orderType != null && !orderType.isEmpty()) {
                    if (orderType.equals("asc")) {
                        expr = expr.orderBy(r.asc(orderBy));
                    } else {
                        expr = expr.orderBy(r.desc(orderBy));
                    }
                } else {
                    expr = expr.orderBy(orderBy);
                }

                orderAply = true;
            }
            expr = addJoin(expr.slice((page - 1) * limit, limit * page));

            Result cursor = addJoin(query)
                    .run(cn);

            Pagination<Object> pagination = new Pagination<>();

            List<Object> items = cursor.toList();
            pagination.setItems(items);
            Result cursorCount = query.count().run(cn);
            pagination.setTotal((long) cursorCount.first());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return res;

    }

    public void notifyOrderAssign(Order order, Client client, Shop shop, DeliveryMan deliveMan) throws Exception {
        // notification entity save to delivery man

        Notification notificationDeliveryMan = new Notification();
        notificationDeliveryMan.setReceiverId(deliveMan.getId());
        notificationDeliveryMan.setSenderId(shop.getId());
        notificationDeliveryMan.setSenderPayload(Map.of("order", order.getDataRepresentation()));
        notificationDeliveryMan.setShopId(shop.getId());
        notificationDeliveryMan.setEvent(ORDER_EVENT.ORDER_ASSIGNED);
        notificationDeliveryMan.setTitle("Nouvelle commande");
        notificationDeliveryMan.setDetails("Vous avez une nouvelle commande à livrer");
        notificationDeliveryMan.setChannel("all");
        notificationDeliveryMan.setRead(false);


        // notification entity save to client
        Notification notificationClient = new Notification();
        notificationClient.setReceiverId(client.getId());
        notificationClient.setSenderId(shop.getId());
        notificationClient.setEvent(ORDER_EVENT.ORDER_ASSIGNED);
        notificationClient.setShopId(shop.getId());
        notificationClient.setSenderPayload(Map.of("order", order.getDataRepresentation()));
        notificationClient.setTitle("Commande en cours de livraison");
        notificationClient.setDetails("Votre commande a été prise en charge par un livreur");
        notificationClient.setChannel("all");
        notificationClient.setRead(false);


        createOne(notificationClient);
        createOne(notificationDeliveryMan);
    }

    public void notifyOrderChange(ORDER_STATUS status, Order order, Client client, Shop shop, DeliveryMan deliveMan) throws Exception {
        // notification entity save to delivery man

        Notification notificationDeliveryMan = null;
        if (deliveMan != null && !status.equals(ORDER_STATUS.ACCEPTED) && !status.equals(ORDER_STATUS.CREATED)) {
            notificationDeliveryMan = new Notification();
            notificationDeliveryMan.setReceiverId(deliveMan.getId());
            notificationDeliveryMan.setSenderId(shop.getId());
            notificationDeliveryMan.setSenderPayload(Map.of("order", order.getDataRepresentation()));
            notificationDeliveryMan.setShopId(shop.getId());
            notificationDeliveryMan.setEvent(ORDER_EVENT.ORDER_ASSIGNED);
            notificationDeliveryMan.setTitle("Nouvelle commande");
            notificationDeliveryMan.setDetails("Vous avez une nouvelle commande à livrer");
            notificationDeliveryMan.setChannel("all");
            notificationDeliveryMan.setRead(false);
        }

        // notification entity save to client
        Notification notificationClient = new Notification();
        notificationClient.setReceiverId(client.getId());
        notificationClient.setSenderId(shop.getId());
        notificationClient.setEvent(ORDER_EVENT.ORDER_ASSIGNED);
        notificationClient.setShopId(shop.getId());
        notificationClient.setSenderPayload(Map.of("order", order.getDataRepresentation()));
        notificationClient.setTitle("Commande en cours de livraison");
        notificationClient.setDetails("Votre commande a été prise en charge par un livreur");
        notificationClient.setChannel("all");
        notificationClient.setRead(false);


        Notification notificationShop = null;

        if (status.equals(ORDER_STATUS.DELIVERED)) {
            notificationShop = new Notification();
            notificationShop.setReceiverId(shop.getId());
            notificationShop.setSenderId(deliveMan.getId());
            notificationShop.setEvent(ORDER_EVENT.ORDER_COMPLETED);
            notificationShop.setShopId(shop.getId());
            notificationShop.setSenderPayload(Map.of("order", order.getDataRepresentation()));
            notificationShop.setTitle("Commande livrée");
            notificationShop.setDetails("Votre commande a été livrée");
            notificationShop.setChannel("all");
            notificationShop.setRead(false);
        }

        if (status.equals(ORDER_STATUS.CREATED)) {
            notificationShop = new Notification();
            notificationShop.setReceiverId(shop.getId());
            notificationShop.setSenderId(client.getId());
            notificationShop.setEvent(ORDER_EVENT.ORDER_CREATED);
            notificationShop.setShopId(shop.getId());
            notificationShop.setSenderPayload(Map.of("order", order.getDataRepresentation()));
            notificationShop.setTitle("Nouvelle commande");
            notificationShop.setDetails("Une nouvelle commande a été passée par un client");
            notificationShop.setChannel("all");
            notificationShop.setRead(false);
        }

        switch (status) {
            case ACCEPTED:
                notificationClient.setEvent(ORDER_EVENT.ORDER_ACCEPTED);
                notificationClient.setTitle("Commande acceptée");
                notificationClient.setDetails("Votre commande a été acceptée par un livreur");
                break;


            case DELIVERED:
                notificationClient.setEvent(ORDER_EVENT.ORDER_COMPLETED);
                notificationClient.setTitle("Commande livrée");
                notificationClient.setDetails("Votre commande a été livrée");
                break;

        }

        createOne(notificationClient);
        if (notificationDeliveryMan != null)
            createOne(notificationDeliveryMan);
        if (notificationShop != null)
            createOne(notificationShop);
    }

    // notify new order registred
    public void notifyNewOrder(Order order, Client client, Shop shop) throws Exception {

        String subject = "Vous avez une nouvelle commande :" + shop.getName().getDefault();
        String content = "Vous avez une nouvelle commande depuis votre boutique " + shop.getName().getDefault();
        Notification notificationShop = new Notification();
        notificationShop = new Notification();
        notificationShop.setReceiverId(shop.getId());
        notificationShop.setSenderId(client.getId());
        notificationShop.setEvent(ORDER_EVENT.ORDER_CREATED);
        notificationShop.setShopId(shop.getId());
        notificationShop.setSenderPayload(Map.of("order", order.getDataRepresentation()));
        notificationShop.setTitle(subject);
        notificationShop.setDetails(content);
        notificationShop.setChannel("all");
        notificationShop.setRead(false);
        super.createOne(notificationShop);

        Device device = deviceService.getOneEntityByColumnProperty("userId", shop.getCustomerId());
        if (device != null) {
            CompletableFuture.supplyAsync(() -> {
                push_event:
                {
                    CloudMessage message = new CloudMessage();
                    message.setSubject(subject);
                    message.setContent(content);
                    Map<String, String> data = new HashMap<>();
                    data.put("id", order.getId());
                    message.setData(data);

                    try {
                        firebaseService.sendNotification(message, Collections.singletonList(device.getTokenFCM()));
                    } catch (FirebaseMessagingException e) {
                        throw new RuntimeException(e);
                    }
                }
                return null;
            });
        }

    }

    public void notifyNewSubscription(Offer offer, Shop shop, User customer) {
        List<Feature> features = offer.getFeatures() == null ? new ArrayList<>() : offer.getFeatures();

        String notificationContent = "Vous avez souscrit à l'offre " + offer.getName().getDefault() + " pour la boutique " + shop.getName().getDefault() + ". <br/> Vous avez désormais accès à toutes les fonctionnalités suivantes : <br/>";

        String title = "\uD83E\uDD73 Nouvelle souscription \uD83E\uDD29";
        for (int i = 0; i < features.size(); i++) {
            notificationContent += ((i + 1) + ". " + features.get(i).getName().getDefault());
            // check icon emoji
            notificationContent += " ✅ <br/>";
        }

        sendNotificationToUser(
                customer,
                title,
                notificationContent
        );
    }

    public void sendNotificationToUser(User user, String title, String content) {
        // mail notification
        String name = (user.getFirstName() == null ? "" : user.getFirstName()) + " " + (user.getLastName() == null ? "" : user.getLastName());
        emailNotificationService.sendNotification(name, user.getEmail(), title, content);


        Device device = deviceService.getOneEntityByColumnProperty("userId", user.getId());
        if (device != null) {
            CompletableFuture.supplyAsync(() -> {
                push_event:
                {
                    CloudMessage message = new CloudMessage();
                    message.setSubject(title);
                    message.setContent(content);
                    Map<String, String> data = new HashMap<>();
                    data.put("id", user.getId());
                    message.setData(data);

                    try {
                        firebaseService.sendNotification(message, Collections.singletonList(device.getTokenFCM()));
                    } catch (FirebaseMessagingException e) {
                        throw new RuntimeException(e);
                    }
                }
                return null;
            });
        }

    }


    public void sendConfirmAccountEmail(String email, String token, String otp) {
        String env = ProfileManager.getActiveProfile();

        String subject = "Confirmation de votre compte";
        String message = "Veuillez confirmer votre compte en cliquant sur le lien ci-dessous";


        String link = appConfig.dashboard().base_link() + "/security/confirm-account?token=" + token;
        String mailHtml = confirmAccountEmail
                .data("title", subject)
                .data("message", message)
                .data("preHeader", subject)
                .data("token", token)
                .data("code", otp)
                .data("product", appConfig.name())
                .data("env", env == "test" || env == "dev")
                .data("link", link)
                .data("base_link", appConfig.dashboard().base_link())
                .render();
        // Send
        CompletableFuture.supplyAsync(() -> {
            reactiveMailer
                    .send(Mail.withHtml(email, subject, mailHtml))
                    //.send(Mail.withHtml("guyaristide@gmail.com", subject, mailHtml))
                    .subscribeAsCompletionStage().thenApply(x -> x);
            return null;
        });
    }

    public void sendResetPasswordAccountEmail(String email, String otp) {
        String env = ProfileManager.getActiveProfile();

        String subject = "Code à usage unique";
        String message = "Veuillez utiliser le code ci-dessous pour confirmer votre opération. Si vous n'êtes pas à l'origine de cette demande, veuillez ignorer ce message";


        String mailHtml = oneTimePasswordEmail
                .data("title", subject)
                .data("message", message)
                .data("preHeader", subject)
                .data("code", otp)
                .data("product", appConfig.name())
                .data("env", env == "test" || env == "dev")
                .render();
        // Send
        CompletableFuture.supplyAsync(() -> {
            reactiveMailer
                    .send(Mail.withHtml(email, subject, mailHtml))
                    //.send(Mail.withHtml("guyaristide@gmail.com", subject, mailHtml))
                    .subscribeAsCompletionStage().thenApply(x -> x);
            return null;
        });
    }

    public void pushNotifications(String title, String content, String image, List<String> tokens) {
        CompletableFuture.supplyAsync(() -> {
            push_event:
            {

                CloudMessage message = new CloudMessage();
                message.setSubject(title);
                message.setContent(content);
                message.setImage(image);
                Map<String, String> data = new HashMap<>();
                message.setData(data);

                try {
                    firebaseService.sendNotification(message, tokens);
                } catch (FirebaseMessagingException e) {
                    throw new RuntimeException(e);
                }
            }
            return null;
        });
    }

    public void sendResetAdminPasswordEmail(String email, String token) {
        String env = ProfileManager.getActiveProfile();

        String subject = "Réinitialisation de votre mot de passe";
        String message = "Vous avez demandé la réinitialisation de votre mot de passe. Veuillez cliquer sur le lien ci-dessous pour le réinitialiser";


        String link = appConfig.dashboard().base_link() + "/auth/forgot/define-access?token=" + token;
        String mailHtml = resetPassword
                .data("title", subject)
                .data("message", message)
                .data("preHeader", subject)
                .data("token", token)
                .data("product", appConfig.name())
                .data("env", env == "test" || env == "dev")
                .data("link", link)
                .data("base_link", appConfig.dashboard().base_link())
                .render();
        // Send
        CompletableFuture.supplyAsync(() -> {
            reactiveMailer
                    .send(Mail.withHtml(email, subject, mailHtml))
                    //.send(Mail.withHtml("guyaristide@gmail.com", subject, mailHtml))
                    .subscribeAsCompletionStage().thenApply(x -> x);
            return null;
        });
    }

    public void sendShopWelcomeEmail(User account, Shop shop) {
        String env = ProfileManager.getActiveProfile();

        String subject = "Bienvenue sur " + appConfig.name();
        String message = "Cher gérant de la boutique " + shop.getName().getDefault() + ", nous vous souhaitons la bienvenue sur " + appConfig.name() + ". Vous pouvez à présent créer votre mot de passe directement sur l'application mobile en faisant une demande de mot de passe ( Mot de passe oublié )";


        String mailHtml = welcomeShopEmail
                .data("title", subject)
                .data("message", message)
                .data("preHeader", subject)
                .data("product", appConfig.name())
                .data("env", env == "test" || env == "dev")
                .render();
        // Send
        CompletableFuture.supplyAsync(() -> {
            reactiveMailer
                    .send(Mail.withHtml(account.getEmail(), subject, mailHtml))
                    //.send(Mail.withHtml("guyaristide@gmail.com", subject, mailHtml))
                    .subscribeAsCompletionStage().thenApply(x -> x);
            return null;
        });
    }

    public void publishSlackMessage(String text) {
        // you can get this instance via ctx.client() in a Bolt app
        var client = Slack.getInstance().methods();
        try {
            // Call the chat.postMessage method using the built-in WebClient
            var result = client.chatPostMessage(r -> r
                            // The token you used to initialize your app
                            .token(appConfig.slackToken())
                            .channel(SLACK_CHANNEL)
                            .text(text)
                    // You could also use a blocks[] array to send richer content
            );
            // Print result, which includes information about the message (like TS)
            System.out.println(result);
        } catch (IOException | SlackApiException e) {
            e.printStackTrace();
        }
    }


    public void notifyShopItemChange(String eventName, String objectId, String shopId) {
        try {
            JSONObject payloadData = new JSONObject();
            payloadData.put("event", eventName);
            payloadData.put("objectId", objectId);

            StartWebSocket.sendEvent(payloadData, "CLIENT", shopId);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void sendOrderAcceptedSms(Order order, String code) {
        // send sms
        String message = "Votre commande a été acceptée. Votre code de confirmation est : " + code + " . Merci pour votre confiance";

        String phone = order.getTelephone();
        // normalise phone
        try {
            smsNotificationService.sendSms(phone, message);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
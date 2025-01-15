package com.neiba.tech.services.notifications;

import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.data.models.User;
import io.quarkus.mailer.Mail;
import io.quarkus.mailer.reactive.ReactiveMailer;
import io.quarkus.qute.Location;
import io.quarkus.qute.Template;
import io.quarkus.runtime.configuration.ProfileManager;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import java.util.concurrent.CompletableFuture;


@ApplicationScoped
public class EmailNotificationService {

    @Location("reset_password")
    Template resetPassword;
    @Location("notification")
    Template notification;

    @Inject
    AppConfig appConfig;

    @Location("delete_shop_email")
    Template deleteShopEmail;
    @Inject
    ReactiveMailer reactiveMailer;

    public void sendReinitializationShopPassword(String subject, String name, String link, String email, String code) {
        String env = ProfileManager.getActiveProfile();

        // show beautiful sout writte info

        System.out.println("**************************************************");
        System.out.println("************ " + subject + " *************");
        System.out.println("************ " + name + " *************");
        System.out.println("************ " + link + " *************");
        System.out.println("************ " + email + " *************");
        System.out.println("************ " + code + " *************");
        System.out.println("**************************************************");

        String mailHtml = resetPassword
                .data("title", subject)
                .data("name", name)
                .data("code", code)
                .data("preHeader", subject)
                .data("product", appConfig.name())
                .data("env", env == "test" || env == "dev")
                .data("link", link)
                .render();
        // Send
        CompletableFuture.supplyAsync(() -> {
            reactiveMailer
                    .send(Mail.withHtml(email, subject, mailHtml))
                    .subscribeAsCompletionStage().thenApply(x -> x);
            return null;
        });
    }

    public void sendNotification(String name, String email, String title, String content) {
        String env = ProfileManager.getActiveProfile();
        String mailHtml = notification
                .data("title", title)
                .data("name", name)
                .data("content", content)
                .data("preHeader", title)
                .data("subSubject", title)
                .data("product", appConfig.name())
                .data("env", env == "test" || env == "dev")
                .data("link", content)
                .render();
        // Send
        String finalEmail = email; //email
        CompletableFuture.supplyAsync(() -> {
            reactiveMailer
                    .send(Mail.withHtml(finalEmail, title, mailHtml))
                    .subscribeAsCompletionStage().thenApply(x -> x);
            return null;
        });
    }

    public void sendOtp(String name, String email, String message) {
        String title = "Code à usage unique";
        sendNotification(name, email, title, message);
    }

    public void sendDeletionEmail(User user, String token) {
        String env = ProfileManager.getActiveProfile();

        String link = appConfig.dashboard().base_link() + "/shop-account/delete/" + token;
        String title = "Confirmation de la suppression de votre compte";
        String mailHtml = deleteShopEmail
                .data("title", "Confirmation de la suppression de votre compte")
                .data("name", user.getHumanName())
                .data("content", title)
                .data("preHeader", title)
                .data("subSubject", title)
                .data("product", appConfig.name())
                .data("env", env == "test" || env == "dev")
                .data("link", link)
                .render();
        // Send
        String finalEmail = user.getEmail(); //email
        CompletableFuture.supplyAsync(() -> {
            reactiveMailer
                    .send(Mail.withHtml(finalEmail, title, mailHtml))
                    .subscribeAsCompletionStage().thenApply(x -> x);
            return null;
        });
    }
}

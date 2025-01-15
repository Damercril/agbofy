package com.neiba.tech.services.notifications;

import com.google.api.core.ApiFuture;
import com.google.auth.oauth2.GoogleCredentials;
import com.google.firebase.FirebaseApp;
import com.google.firebase.FirebaseOptions;
import com.google.firebase.messaging.*;
import com.neiba.tech.core.config.AppConfig;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

import javax.annotation.PostConstruct;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.List;

@ApplicationScoped
public class FirebaseService {

    public static String EVENT_NEW_GROUP_MEMBER = "NEW_GROUP_MEMBER";
    public static String EVENT_NEW_CONVERSATION_MEMBER = "NEW_CONVERSATION_MEMBER";
    public static String EVENT_CONVERSATION_CHANGE = "CONVERSATION_CHANGE";
    public static String EVENT_GROUP_CHANGE = "GROUP_CHANGE";
    public static String EVENT_NEW_MESSAGE = "NEW_MESSAGE";
    public static String EVENT_DELETE_MESSAGE = "DELETE_MESSAGE";
    public static String EVENT_LOG_OUT = "LOG_OUT";
    private FirebaseMessaging firebaseMessaging;


    @Inject
    AppConfig appConfig;

    @PostConstruct
    void onConstructed() throws IOException {
        System.out.println("@FirebaseService constructed");


        getInstance();


    }

    private void getInstance() throws IOException {
        if (FirebaseApp.getApps() == null || FirebaseApp.getApps().isEmpty()) {

            FileInputStream serviceAccount =
                    new FileInputStream(appConfig.fire_base_config_file());
            GoogleCredentials googleCredentials = GoogleCredentials
                    .fromStream(serviceAccount);
            FirebaseOptions firebaseOptions = FirebaseOptions
                    .builder()
                    .setCredentials(googleCredentials)
                    .build();

            FirebaseApp app = FirebaseApp.initializeApp(firebaseOptions, "agbofy-app");
            firebaseMessaging = FirebaseMessaging.getInstance(app);
        }

    }

    public FirebaseMessaging getFirebaseMessaging() {
        if (firebaseMessaging == null) {
            try {
                getInstance();
            } catch (IOException e) {
                e.printStackTrace();
                throw new RuntimeException(e);
            }
        }
        return firebaseMessaging;
    }


    public ApiFuture<BatchResponse> sendNotification(CloudMessage note, List<String> tokens) throws FirebaseMessagingException {
        System.out.println("sendNotification : " + note.getSubject() + " " + note.getContent() + " " + tokens.size());
        Notification notification = Notification
                .builder()
                .setTitle(note.getSubject())
                .setBody(note.getContent())
                .build();
        MulticastMessage message = MulticastMessage
                .builder()
                .addAllTokens(tokens)
                .setNotification(notification)
                .putAllData(note.getData())
                .build();
        return getFirebaseMessaging().sendMulticastAsync(message);
    }

}

package com.neiba.tech.core.senders;

import com.fasterxml.jackson.databind.json.JsonMapper;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.json.Json;
import jakarta.json.JsonObject;
import jakarta.json.JsonReader;
import org.apache.http.HttpResponse;
import org.apache.http.client.HttpClient;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.HttpClientBuilder;
import org.apache.http.util.EntityUtils;

import java.io.StringReader;
import java.util.Map;

@ApplicationScoped
public class DirectRouteSMS implements ISmsSender {


    @Override
    public boolean send(String recipient, String message) throws Exception {

/*

    base_url: "https://directroutesms.com/api/v3/"
    token: 10|WhRYFtwnh1cCqmvzr6xabttN5jtYoBHpKYqMDUSQ
    secret: 10|WhRYFtwnh1cCqmvzr6xabttN5jtYoBHpKYqMDUSQ
    sender: WENI
 */
        String senderId = "AGBOFY";//appConfig.sms().sender();
        String token = "";// appConfig.sms().token();
        String baseUrl = "https://directroutesms.com/api/v3/";// appConfig.sms().baseUrl();

        // if phone begin 00 replace with +
        if (recipient.startsWith("00")) {
            recipient = recipient.replaceFirst("00", "");
        }

        // supprimer le +
        if (recipient.startsWith("+")) {
            recipient = recipient.replaceFirst("\\+", "");
        }
        Map<String, Object> data = Map.of(
                "recipient", recipient,
                "sender_id", senderId,
                "message", message
        );
        System.out.println(data);
        HttpPost post = new HttpPost(baseUrl + "sms/send");
        HttpClient client = HttpClientBuilder.create().build();
        String json = new JsonMapper().writeValueAsString(data);
        StringEntity entity = new StringEntity(json);
        post.setHeader("Accept", "application/json");
        post.setHeader("Content-type", "application/json");
        post.setHeader("Authorization", "Bearer " + token);

        post.setEntity(entity);
        HttpResponse response = client.execute(post);
        System.out.println(response);
        if (response.getStatusLine().getStatusCode() == 200) {
            String responseContent = EntityUtils.toString(response.getEntity());
            // Extraction du contenu Json de la response
            System.out.println(responseContent);
            JsonReader jsonreader = Json.createReader(new StringReader(responseContent));
            JsonObject result = jsonreader.readObject();
            return true;
        }

        return false;
    }
}



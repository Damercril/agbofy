package com.neiba.tech.core.gateway;

import com.neiba.tech.core.config.AppConfig;
import jakarta.json.Json;
import jakarta.json.JsonObject;
import jakarta.json.JsonReader;
import org.apache.http.HttpEntity;
import org.apache.http.StatusLine;
import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.mime.MultipartEntityBuilder;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.util.EntityUtils;

import java.io.StringReader;

public class CinetpayHelper {

    public static JsonObject cinetPayTransById(String idTrans, AppConfig integrator) {
        try {
            HttpPost post = new HttpPost(integrator.paymentGateway().baseUrl() + "?method=checkPayStatus");

            // send a JSON data


            HttpEntity formData = MultipartEntityBuilder.create()
                    .addTextBody("cpm_trans_id", idTrans)
                    .addTextBody("apikey", integrator.paymentGateway().apiKey())
                    .addTextBody("cpm_site_id", integrator.paymentGateway().siteId())
                    .build();

            // Ajout des données d


            post.setEntity(formData);

            try (CloseableHttpClient httpClient = HttpClients.createDefault();
                 CloseableHttpResponse response = httpClient.execute(post)) {

                StatusLine sl = response.getStatusLine();
                System.out.println(response);
                System.out.println(sl);
                if (sl.getStatusCode() == 200) {
                    String result = EntityUtils.toString(response.getEntity());
                    System.out.println(result);
                    JsonReader jsonreader = Json.createReader(new StringReader(result));
                    JsonObject jObject = jsonreader.readObject();

                    if (jObject.containsKey("transaction")) {
                        System.out.println("====== Extraction des données contenu dans l'object Json 'transaction' ======");
                        //JsonObject dataJson = jObject.getJsonObject("transaction");
                        return jObject.getJsonObject("transaction");
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            return null;

        } catch (Exception ex) {
            ex.printStackTrace();
            return null;
        }

    }
}

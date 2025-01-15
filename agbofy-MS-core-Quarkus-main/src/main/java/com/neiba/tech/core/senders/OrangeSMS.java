package com.neiba.tech.core.senders;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.enterprise.context.ApplicationScoped;
import org.apache.http.HttpEntity;
import org.apache.http.NameValuePair;
import org.apache.http.StatusLine;
import org.apache.http.client.ClientProtocolException;
import org.apache.http.client.ResponseHandler;
import org.apache.http.client.entity.UrlEncodedFormEntity;
import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.StringEntity;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.message.BasicNameValuePair;
import org.apache.http.util.EntityUtils;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@ApplicationScoped // => normal scope
public class OrangeSMS implements ISmsSender {

    //

    private String appId = "fH16KYD9szI77NmW";
    private String authorization_header = "Basic UEhsWkVOZVh3dGVEWjhiMTg2RmxaTlRuckF6SFBGelE6bW5sRnp5MHJ4MHNxRDR1Ug==";
    private String token;

    public OrangeSMS() {

    }

    private String auth() {


        HttpPost post = new HttpPost("https://api.orange.com/oauth/v3/token");

        // send a JSON data
        post.addHeader("Authorization", this.authorization_header);
        post.addHeader("content-type", "application/x-www-form-urlencoded");


        try {
            List<NameValuePair> nameValuePairList = new ArrayList<NameValuePair>();
            nameValuePairList.add(new BasicNameValuePair("grant_type", "client_credentials"));
            UrlEncodedFormEntity formEntity = new UrlEncodedFormEntity(nameValuePairList, "utf-8");
            formEntity.setContentType("application/x-www-form-urlencoded; charset=UTF-8");
            post.setEntity(formEntity);
        } catch (UnsupportedEncodingException e) {
            e.printStackTrace();
            return null;
        }

        try (CloseableHttpClient httpClient = HttpClients.createDefault();
             CloseableHttpResponse response = httpClient.execute(post)) {

            StatusLine sl = response.getStatusLine();
            System.out.println(sl);
            if (sl.getStatusCode() == 200) {
                String result = EntityUtils.toString(response.getEntity());

                ObjectMapper mapper = new ObjectMapper();
                OrangeSMSAuthResponse res = mapper.readValue(result, OrangeSMSAuthResponse.class);
                String token = res.getAccessToken();
                System.out.println(token);
                return token;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /*
    {
	"outboundSMSMessageRequest": {
		"address": "tel:+{{recipientPhoneNumber}}",
		"senderAddress":"tel:+{{devPhoneNumber}}",
		"outboundSMSTextMessage": {
			"message": "Hello!"
		}
	}
}
     */

    /*
    curl -X POST -H "Authorization: Bearer {{access_token}}" \
    -H "Content-Type: application/json" \
    -d '{"outboundSMSMessageRequest":{ \
            "address": "tel:+{{recipient_phone_number}}", \
            "senderAddress":"tel:+{{country_sender_number}}", \
            "outboundSMSTextMessage":{ \
                "message": "Hello!" \
            } \
        } \
    }' \
    "https://api.orange.com/smsmessaging/v1/outbound/tel%3A%2B{{country_sender_number}}/requests"
     */
    @Override
    public boolean send(String phone, String message) throws JsonProcessingException {
        this.token = this.auth();

        // normalize phone number

        String devPhoneNumber = "2250758018026";
        phone = phone.replaceAll("\\+", "");
        Map<String, Object> body = new HashMap<>();
        Map<String, Object> outboundSMSMessageRequest = new HashMap<>();
        Map<String, Object> outboundSMSTextMessage = new HashMap<>();
        outboundSMSMessageRequest.put("address", "tel:+" + phone);
        outboundSMSMessageRequest.put("senderAddress", "tel:+" + devPhoneNumber);
        outboundSMSTextMessage.put("message", message);
        outboundSMSMessageRequest.put("outboundSMSTextMessage", outboundSMSTextMessage);
        body.put("outboundSMSMessageRequest", outboundSMSMessageRequest);


        // UTF-8 new ObjectMapper().writeValueAsString(body);
        String bodyContent = new ObjectMapper().writeValueAsString(body);
        System.out.println(bodyContent);

        String url = "https://api.orange.com/smsmessaging/v1/outbound/tel%3A%2B" + devPhoneNumber + "/requests";
        HttpPost post = new HttpPost(url);
        System.out.println(url);
        // send a JSON data
        post.addHeader("Authorization", "Bearer " + this.token);
        post.addHeader("Content-Type", "application/json;charset=UTF-8");
        post.setEntity(new StringEntity(bodyContent, "UTF-8"));
        try (CloseableHttpClient httpClient = HttpClients.createDefault();
             CloseableHttpResponse response = httpClient.execute(post)) {
            String result = EntityUtils.toString(response.getEntity());
            StatusLine sl = response.getStatusLine();
            System.out.println(sl);
            System.out.println(result);
            System.out.println("sl.getStatusCode() :: " + sl.getStatusCode());
            if (sl.getStatusCode() == 201) {

                System.out.println(result);
                JsonNode resultNode = new ObjectMapper().readTree(result);
                String resourceURL = resultNode.get("outboundSMSMessageRequest").get("resourceURL").toString();
                return true;
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean sendV3(String phone, String message) throws JsonProcessingException {
        this.token = this.auth();

        // normalize phone number

        String devPhoneNumber = "2250758018026";
        phone = phone.replaceAll("\\+", "");

        try (CloseableHttpClient httpclient = HttpClients.createDefault()) {
            String url = "https://api.orange.com/smsmessaging/v1/outbound/tel%3A%2B" + devPhoneNumber + "/requests";
            HttpPost httpPost = new HttpPost(url);
            httpPost.setHeader("Accept", "application/json");
            httpPost.setHeader("Content-type", "application/json");
            httpPost.addHeader("Authorization", "Bearer " + this.token);

            Map<String, Object> body = new HashMap<>();
            Map<String, Object> outboundSMSMessageRequest = new HashMap<>();
            Map<String, Object> outboundSMSTextMessage = new HashMap<>();
            outboundSMSMessageRequest.put("address", "tel:+" + phone);
            outboundSMSMessageRequest.put("senderAddress", "tel:+" + devPhoneNumber);
            outboundSMSTextMessage.put("message", message);
            outboundSMSMessageRequest.put("outboundSMSTextMessage", outboundSMSTextMessage);
            body.put("outboundSMSMessageRequest", outboundSMSMessageRequest);


            String json = new ObjectMapper().writeValueAsString(body);

            StringEntity stringEntity = new StringEntity(json);
            httpPost.setEntity(stringEntity);

            System.out.println("Executing request " + httpPost.getRequestLine());

            // Create a custom response handler
            ResponseHandler<String> responseHandler = response -> {
                int status = response.getStatusLine().getStatusCode();
                System.out.println(response.getStatusLine());
                System.out.println(response.getEntity());
                if (status >= 200 && status < 300) {
                    HttpEntity entity = response.getEntity();
                    return entity != null ? EntityUtils.toString(entity) : null;
                } else {
                    throw new ClientProtocolException("Unexpected response status: " + status);
                }
            };
            String responseBody = httpclient.execute(httpPost, responseHandler);
            System.out.println("----------------------------------------");
            System.out.println(responseBody);

            return true;
        } catch (IOException e) {
            e.printStackTrace();
        }
        return false;
    }

    public String getToken() {
        return token;
    }

    public void setToken(String token) {
        this.token = token;
    }
}

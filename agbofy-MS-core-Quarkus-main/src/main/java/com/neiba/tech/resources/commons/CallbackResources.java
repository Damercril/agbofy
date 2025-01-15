package com.neiba.tech.resources.commons;

import com.neiba.tech.core.commons.Utilities;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.gateway.CinetpayHelper;
import com.neiba.tech.data.models.*;
import com.neiba.tech.services.*;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.json.JsonObject;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.MultivaluedMap;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.time.Instant;
import java.time.OffsetDateTime;
import java.util.HashMap;
import java.util.Map;

@Default
@Path("callback")
@RequestScoped
@Tag(name = "Callback API", description = "Api pour les notifications de paiement, de livraison, etc.")
public class CallbackResources {

    @Inject
    ShopService shopService;


    @Inject
    OfferService offerService;
    @Inject
    UserService userService;
    @Inject
    SubscriptionService subscriptionService;
    @Inject
    PaymentService paymentService;

    @Inject
    AppConfig appConfig;

    @Path("payment-notify")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    public Response notifyCinetpay(MultivaluedMap<String, Object> body) {
        System.out.println("notifyCinetpay::");
        System.out.println(body);
        Object response = Boolean.TRUE;

        try {
            if (!body.isEmpty()) {

                Payment payment = paymentService.getEntity(body.get("cpm_trans_id").get(0).toString());

                if (payment == null) {
                    throw new Exception("Payment not found");
                }

                String cpm_transId = body.get("cpm_trans_id").get(0).toString();

                JsonObject dataJson = CinetpayHelper.cinetPayTransById(cpm_transId, appConfig);
                response = Boolean.TRUE;
                String cpm_result = dataJson.getString("cpm_result");
                String cpm_status = dataJson.getString("cpm_trans_status");
                String cpm_amount = dataJson.getString("cpm_amount");
                String payment_method = dataJson.getString("payment_method");
                String cpm_phone_prefixe = dataJson.getString("cpm_phone_prefixe");
                String cel_phone_num = dataJson.getString("cel_phone_num");

                Map<String, Object> gatewayData = new HashMap<>();
                gatewayData.put("cpm_result", cpm_result);
                gatewayData.put("cpm_status", cpm_status);
                gatewayData.put("cpm_amount", cpm_amount);
                gatewayData.put("payment_method", payment_method);
                gatewayData.put("cpm_phone_prefixe", cpm_phone_prefixe);
                gatewayData.put("cel_phone_num", cel_phone_num);


                String ref = (dataJson.containsKey("cpm_phone_prefixe") ? dataJson.getString("cpm_phone_prefixe") : "") + (dataJson.containsKey("cel_phone_num") ? dataJson.getString("cel_phone_num") : ""); //cpm_phone_prefixe
                DateFormat df = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
                Instant paymentDate = df.parse(dataJson.getString("updated_at")).toInstant();

                //payment.setReference(ref);
                payment.setGatewayResponse(gatewayData);

                payment.setExternalId(cpm_transId);
                payment.setProcessedAt(Utilities.ofInstant(paymentDate));

                paymentService.updateEntity(payment);
                if (cpm_result.equals("00")) {
                    String[] transaction_ids = payment.getInternalId().split("#");// transaction + "#" + shopId + "#" + offerId + "#" + customerId
                    String shopId = transaction_ids[1];
                    String offerId = transaction_ids[2];

                    Shop shop = shopService.getEntity(shopId);
                    Offer offer = offerService.getEntity(offerId);
                    User customer = userService.getEntity(shop.getCustomerId());



                    subscriptionService.createNewSubscription(shop, customer, offer, payment);

                }


            } else {
                response = Boolean.FALSE;
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return Response.status(200).entity(response).build();
    }

}

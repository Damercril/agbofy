package com.neiba.tech.resources.shop;

import com.neiba.tech.StartWebSocket;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.config.FOLDERS;
import com.neiba.tech.core.features.customer.IShopCommunicationFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.Client;
import com.neiba.tech.data.models.Device;
import com.neiba.tech.data.models.User;
import com.neiba.tech.data.request.customer.SendClientMessageRequest;
import com.neiba.tech.services.*;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claim;
import org.eclipse.microprofile.jwt.Claims;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;
import org.jose4j.json.internal.json_simple.JSONObject;

import java.util.List;
import java.util.stream.Collectors;

import static com.neiba.tech.StartWebSocket.USER_TYPE_CLIENT;

@Default
@Path("customer/communication")
@RequestScoped
@Tag(name = "Customer communication",
        description = "Ends points pour la communication avec les clients.")
public class CommunicationResources implements IShopCommunicationFeature {

    @Inject
    CloudFileService cloudFileService;
    @Inject
    ClientService clientService;
    @Inject
    UserService userService;
    @Inject
    DeviceService deviceService;


    @Inject
    @Claim(standard = Claims.kid)
    String customerId;
    @Inject
    @Claim("shopId")
    String shopId;
    @Inject
    NotificationService notificationService;


    @Override
    @RolesAllowed({"Customer"})
    public Response sendClientMessage(SendClientMessageRequest body, String host) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            User user = userService.getEntity(customerId);


            String imageURI = null;
            if (body.image != null) {
                imageURI = cloudFileService.extractImage(body.image, FOLDERS.SHOP_COMMUNICATION);
            }

           try{
               JSONObject jsonObject = new JSONObject();
               jsonObject.put("title", body.title);
               jsonObject.put("message", body.message);
               jsonObject.put("image", imageURI);
               StartWebSocket.sendEvent(jsonObject, USER_TYPE_CLIENT, shopId);
           }catch (Exception e) {
               e.printStackTrace();
           }

            List<Client> clients = clientService.getAllWithFilterColumnArray("shopsIds", shopId);
            if (clients.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Aucun client trouvé.");
                response.setStatusMessage("Aucun client trouvé.");
                return Response.status(200).entity(response).build();
            }
            Device device = new Device();
            List<Device> devices = deviceService.getAll(clients.stream().map(Client::getId).collect(Collectors.toList()));

            if (devices.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Aucun client trouvé.");
                response.setStatusMessage("Aucun client trouvé.");
                return Response.status(200).entity(response).build();
            }


            notificationService.pushNotifications(
                    body.title,
                    body.message,
                    imageURI,
                    devices.stream().map(Device::getTokenFCM).collect(Collectors.toList())
            );
            response.setData(user);
            response.setStatusCode(HttpContextStatus.MOBILE_SUCCESS_OPERATION);
            response.setStatusMessage("Push envoyé avec succès.");

        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la récupération du profil.");
        }
        return Response.status(200).entity(response).build();
    }
}

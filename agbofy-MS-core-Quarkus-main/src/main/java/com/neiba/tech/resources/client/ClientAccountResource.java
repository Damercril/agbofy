package com.neiba.tech.resources.client;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.exceptions.ShopDataUnauthorizeException;
import com.neiba.tech.core.features.client.IClientAccountFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.Client;
import com.neiba.tech.data.models.Shop;
import com.neiba.tech.data.request.client.ClientLoginRequest;
import com.neiba.tech.data.request.client.ClientRegistrationRequest;
import com.neiba.tech.services.*;
import io.smallrye.jwt.build.Jwt;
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

import java.time.Instant;
import java.util.*;


@Default
@Path("mobile/client/account")
@RequestScoped
@Tag(name = "Client account ",
        description = "Ends points pour la gestion du compte client, inscription, connexion, mot de passe oublié, etc.")
public class ClientAccountResource implements IClientAccountFeature {

    @Inject
    ShopService shopService;

    @Inject
    ClientService clientService;

    @Inject
    Validator validator;
    @Inject
    @Claim("shopId")
    String shopId;
    @Inject
    @Claim(standard = Claims.kid)
    String clientId;


    @Override
    @RolesAllowed({"Public-shop"})
    public Response createAccount(ClientRegistrationRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            Map<String, Set> violations = new ValidatorFactory<ClientRegistrationRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);

            // check if user already exist
            List<Client> users = clientService.getAllWithFilterColumn("phone", body.phone);

            if (!users.isEmpty()) {
                Client user = users.get(0);

                if (user.getPassword() != null) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Un compte avec cet contact existe déjà.");
                    response.setStatusMessage("Un compte avec cet contact existe déjà.");
                    return Response.status(200).entity(response).build();
                }
            }
            if (body.email != null && users.isEmpty()) {
                users = clientService.getAllWithFilterColumn("email", body.email);
                if (!users.isEmpty()) {
                    Client user = users.get(0);

                    if (user.getPassword() != null) {
                        response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                        response.setData("Un compte avec cet email existe déjà.");
                        response.setStatusMessage("Un compte avec cet email existe déjà.");
                        return Response.status(200).entity(response).build();
                    }
                }
            }
            Client client = null;
            if (!users.isEmpty()) {
                client = users.get(0);

                if (client.getAnonymous() != true && client.getPassword() != null) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Un compte avec cet contact existe déjà.");
                    response.setStatusMessage("Un compte avec cet contact existe déjà.");
                    return Response.status(200).entity(response).build();
                }
                client.setAnonymous(false);
                List<String> shopsIds = client.getShopsIds();
                if (shopsIds == null)
                    shopsIds = new ArrayList<>();
                shopsIds.add(shopId);
                Set<String> shopsIdsSet = Set.copyOf(shopsIds);
                client.setShopsIds(new ArrayList<>(shopsIdsSet));

            } else {
                client = new Client();
                client.setPhone(body.phone);
                client.setShopsIds(Collections.singletonList(shopId));
                client.setAnonymous(false);
                client.setId(clientService.createOne(client));
            }

            client.setEmail(body.email);
            client.setFirstName(body.firstName);
            client.setLastName(body.lastName);
            client.setPassword(body.password);
            clientService.updateEntity(client);

            // connect client

            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(shop.getId())
                    .groups("Client")
                    .claim("shopId", shop.getId())
                    .claim(Claims.kid, client.getId())
                    .expiresAt(expired).sign();

            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Compte créé avec succès.");
        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_SHOP_NOT_AVAILABLE);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la création du compte.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Public-shop"})
    public Response loginClient(ClientLoginRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            Map<String, Set> violations = new ValidatorFactory<ClientLoginRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }
            Shop shop = shopService.getEntity(shopId);
            shop.validateShopAvailabilityForPublicShop(shop);

            List<Client> users = clientService.getAllWithFilterColumn("phone", body.login);
            if (users.isEmpty()) {
                users = clientService.getAllWithFilterColumn("email", body.login);
            }
            if (users.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Aucun compte avec cet contact n'a été trouvé.");
                response.setStatusMessage("Aucun compte avec cet contact n'a été trouvé.");
                return Response.status(200).entity(response).build();
            }

            Client client = users.get(0);

            if (client.getPassword() == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Aucun compte avec cet contact n'a été trouvé.");
                response.setStatusMessage("Aucun compte avec cet contact n'a été trouvé.");
                return Response.status(200).entity(response).build();
            }

            if (!client.getPassword().equals(body.password)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Mot de passe incorrect.");
                response.setStatusMessage("Mot de passe incorrect.");
                return Response.status(200).entity(response).build();
            }

            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(shop.getId())
                    .groups("Client")
                    .claim("shopId", shop.getId())
                    .claim(Claims.kid, client.getId())
                    .expiresAt(expired).sign();

            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Compte créé avec succès.");

        } catch (ShopDataUnauthorizeException e) {
            response.setStatusCode(HttpContextStatus.ERROR_SHOP_NOT_AVAILABLE);
            response.setData(e.getMessage());
            response.setStatusMessage(e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la création du compte.");
        }
        return Response.status(200).entity(response).build();
    }
}

package com.neiba.tech.resources.deliveryman;


import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.commons.Utilities;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.features.deliveryman.IDeliverymanAuthFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.DeliveryMan;
import com.neiba.tech.data.request.AuthRequest;
import com.neiba.tech.data.request.customer.ChangePasswordCodeRequest;
import com.neiba.tech.data.request.customer.ChangePasswordRequest;
import com.neiba.tech.data.request.customer.RequestChangePasswordRequest;
import com.neiba.tech.services.DeliveryManService;
import com.neiba.tech.services.notifications.EmailNotificationService;
import com.neiba.tech.services.notifications.SMSNotificationService;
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
import java.util.List;
import java.util.Map;
import java.util.Set;

@Default
@Path("delivery-man/account")
@RequestScoped
@Tag(name = "Delivery man account ", description = "Api pour les ressources liées au compte du livreur")
public class AccountResources implements IDeliverymanAuthFeature {


    @Inject
    Validator validator;
    @Inject
    DeliveryManService userService;

    @Inject
    AppConfig appConfig;
    @Inject
    SMSNotificationService smsNotificationService;
    @Inject
    EmailNotificationService emailNotificationService;

    @Inject
    @Claim(standard = Claims.kid)
    String deliveryManId;

    @Override
    public Response auth(AuthRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            // validation

            Map<String, Set> violations = new ValidatorFactory<AuthRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("Les informations de connexion ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }

            List<DeliveryMan> _users = userService.getAllWithFilterColumn("phone", body.login);
            if (_users.isEmpty()) {
                _users = userService.getAllWithFilterColumn("email", body.login);
            }

            if (_users.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Ce compte n'existe pas.");
                response.setStatusMessage("Le compte n'existe pas.");
                return Response.status(200).entity(response).build();
            }

            DeliveryMan user = _users.get(0);

            if (user.getPassword() == null) {
                response.setStatusCode(HttpContextStatus.MOBILE_ERROR_PASSWORD_NOT_DEFINED);
                response.setData("Vous devez définir un mot de passe pour ce compte.");
                response.setStatusMessage("Vous devez définir un mot de passe pour ce compte.");
                return Response.status(200).entity(response).build();
            }

            // check password
            if (!user.getPassword().equals(body.password)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Mot de passe incorrect.");
                response.setStatusMessage("Le mot de passe est incorrect.");
                return Response.status(200).entity(response).build();
            }

            // send token
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("DeliveryMan")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // Notification service : send OTP
            response.setData(Map.of("token", token, "user", user));
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            return Response.status(200).entity(response).build();

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la demande de changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response requestChangePassword(RequestChangePasswordRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            // validation

            Map<String, Set> violations = new ValidatorFactory<RequestChangePasswordRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("Les informations de connexion ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }

            List<DeliveryMan> _users = userService.getAllWithFilterColumn("phone", body.login);
            if (_users.isEmpty()) {
                _users = userService.getAllWithFilterColumn("email", body.login);
            }

            if (_users.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Ce compte n'existe pas.");
                response.setStatusMessage("Le compte n'existe pas.");
                return Response.status(200).entity(response).build();
            }

            DeliveryMan user = _users.get(0);

            // Notification service : send OTP

            String otp = Utilities.generateOTPCode(4);
            user.setVerificationCode(otp);
            userService.updateEntity(user);
            String message = "Votre code de vérification est : " + user.getVerificationCode();


            String name = (user.getFirstName() != null ? user.getFirstName() : "") + " " + (user.getLastName() != null ? user.getLastName() : "");

            if (user.getPhone() != null) {
                // send sms
                try {
                    smsNotificationService.sendOtp(user.getPhone(), message);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }

            if (user.getEmail() != null) {
                // send email
                try {
                    emailNotificationService.sendOtp(name, user.getEmail(), message);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }

            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            response.setData(otp);
            return Response.status(200).entity(response).build();

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la demande de changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response changePassword(ChangePasswordRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            // validation

            Map<String, Set> violations = new ValidatorFactory<ChangePasswordRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("Les informations de connexion ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }

            DeliveryMan user = userService.getEntity(deliveryManId);


            user.setPassword(body.password);
            userService.updateEntity(user);

            // send token
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("DeliveryMan")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // Notification service : send OTP
            response.setData(Map.of("token", token, "user", user));
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            return Response.status(200).entity(response).build();

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la demande de changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response changePasswordForCode(ChangePasswordCodeRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            // validation

            Map<String, Set> violations = new ValidatorFactory<ChangePasswordCodeRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("Les informations de connexion ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }
            DeliveryMan user = userService.getOneEntityByColumnProperty("phone", body.login);
            if (user == null) {
                user = userService.getOneEntityByColumnProperty("email", body.login);
            }

            if (user == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Ce compte n'existe pas.");
                response.setStatusMessage("Le compte n'existe pas.");
                return Response.status(200).entity(response).build();
            }


            // verify code
            if (!user.getVerificationCode().equals(body.code)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Code de vérification incorrect.");
                response.setStatusMessage("Code de vérification incorrect.");
                return Response.status(200).entity(response).build();
            }

            user.setPassword(body.password);
            userService.updateEntity(user);

            // send token
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("DeliveryMan")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // Notification service : send OTP
            response.setData(Map.of("token", token, "user", user));
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            return Response.status(200).entity(response).build();

        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors de la demande de changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response definePassword(ChangePasswordCodeRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            // validation

            Map<String, Set> violations = new ValidatorFactory<ChangePasswordCodeRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("Les informations de connexion ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }

            DeliveryMan user = userService.getOneEntityByColumnProperty("phone", body.login);
            if (user == null) {
                user = userService.getOneEntityByColumnProperty("email", body.login);
            }

            if (user == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Ce compte n'existe pas.");
                response.setStatusMessage("Le compte n'existe pas.");
                return Response.status(200).entity(response).build();
            }

            // verify code
            if (!user.getVerificationCode().equals(body.code)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Code de vérification incorrect.");
                response.setStatusMessage("Code de vérification incorrect.");
                return Response.status(200).entity(response).build();
            }


            user.setPassword(body.password);
            userService.updateEntity(user);

            // send token
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("DeliveryMan")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // Notification service : send OTP
            response.setData(Map.of("token", token, "user", user));
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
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

package com.neiba.tech.resources.shop;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.commons.Utilities;
import com.neiba.tech.core.config.AppConfig;
import com.neiba.tech.core.features.customer.ICustomerAuthFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.enums.OTP_OPERATION_TYPE;
import com.neiba.tech.data.models.*;
import com.neiba.tech.data.request.AuthRequest;
import com.neiba.tech.data.request.customer.ChangePasswordCodeRequest;
import com.neiba.tech.data.request.customer.ChangePasswordRequest;
import com.neiba.tech.data.request.customer.RequestChangePasswordRequest;
import com.neiba.tech.services.*;
import com.neiba.tech.services.notifications.EmailNotificationService;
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
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

@Default
@Path("customer/security")
@RequestScoped
@Tag(name = "Customer security",
        description = "Ends points pour la gestion de la sécurité des clients (authentification, mot de passe, etc)")
public class AccountResources implements ICustomerAuthFeature {
    @Inject
    ShopService shopService;
    @Inject
    CloudFileService cloudFileService;

    @Inject
    UserService userService;
    @Inject
    DeliveryManService deliveryManService;

    @Inject
    ArticleCategoryService articleCategoryService;
    @Inject
    ArticleService articleService;

    @Inject
    OrderService orderService;

    @Inject
    Validator validator;
    @Inject
    AppConfig appConfig;
    @Inject
    @Claim(standard = Claims.kid)
    String customerId;

    @Inject
    EmailNotificationService emailNotificationService;
    @Inject
    OtpService otpService;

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

            List<User> _users = userService.getAllWithFilterColumn("phone", body.login);
            if (_users.isEmpty()) {
                _users = userService.getAllWithFilterColumn("email", body.login);
            }

            if (_users.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Ce compte n'existe pas.");
                response.setStatusMessage("Le compte n'existe pas.");
                return Response.status(200).entity(response).build();
            }

            User user = _users.get(0);

            // check password
            if (user.getPassword() == null || !user.getPassword().equals(body.password)) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Mot de passe incorrect.");
                response.setStatusMessage("Le mot de passe est incorrect.");
                return Response.status(200).entity(response).build();
            }

            // send token
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("Customer")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // Notification service : send OTP
            response.setData(token);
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
                response.setStatusMessage("Les informations saisies ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }

            List<User> _users = userService.getAllWithFilterColumn("phone", body.login);
            if (_users.isEmpty()) {
                _users = userService.getAllWithFilterColumn("email", body.login);
            }

            if (_users.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Ce compte n'existe pas.");
                response.setStatusMessage("Ce compte n'existe pas.");
                return Response.status(200).entity(response).build();
            }
            User user = _users.get(0);

            // send token
            Instant expired = Instant.now().plusSeconds(24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("Pre-Customer")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // Notification service : send OTP

            // https://agbofy.poc-demo/change-password?token=skndlkv,smld;vf;dùv;ùdf;vùf;ùmsv;ùvf;ù

            // link ; subSubject ; name

            String link = appConfig.dashboard().base_link() + "change-password?token=" + token;
            String subSubject = "Demande de changement de mot de passe";
            String name = user.getHumanName();

            String code = Utilities.generateOTPCode(4);


            Otp otp = new Otp();
            otp.setCode(code);
            otp.setUserId(user.getId());
            otp.setOperationType(OTP_OPERATION_TYPE.REINITIALIZE_PASSWORD);

            OffsetDateTime expiredAfter = OffsetDateTime.now().plusMinutes(24 * 60);
            otp.setExpiresAt(expiredAfter);
            otpService.createOne(otp);

            emailNotificationService.sendReinitializationShopPassword(subSubject, name, link, user.getEmail(), code);

            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Un code de vérification vous a été envoyé par SMS et par mail.");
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
    @RolesAllowed({"Pre-Customer"})
    public Response changePasswordForPrCustomer(ChangePasswordRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            // validation

            Map<String, Set> violations = new ValidatorFactory<ChangePasswordRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("Les informations saisies ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }

            User user = userService.getEntity(customerId);

            user.setPassword(body.password);
            user.setLastPassword(user.getPassword());
            user.setLastPasswordDate(OffsetDateTime.now());

            userService.updateEntity(user);

            // ---------------------------------------------------------------------------------------- //
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("Customer")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // Notification service : send OTP
            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            return Response.status(200).entity(response).build();
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors du changement de mot de passe.");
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
                response.setStatusMessage("Les informations saisies ne sont pas valides.");
                return Response.status(200).entity(response).build();
            }

            List<User> _users = userService.getAllWithFilterColumn("phone", body.login);
            if (_users.isEmpty()) {
                _users = userService.getAllWithFilterColumn("email", body.login);
            }

            User _user = _users.get(0);


            if (_user == null) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Ce compte n'existe pas.");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            List<Otp> _otps = otpService.getAllWithFilterColumn("code", body.code);
            if (_otps.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Code invalide.");
                response.setStatusMessage("le code est invalide.");
                return Response.status(200).entity(response).build();
            }
            _otps = _otps.stream().filter(otp -> otp.getOperationType() == OTP_OPERATION_TYPE.REINITIALIZE_PASSWORD &&
                    otp.getExpiresAt().isAfter(OffsetDateTime.now())
                    && _user.getId().equals(otp.getUserId())
            ).collect(Collectors.toList());

            if (_otps.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Code expiré.");
                response.setStatusMessage("le code a expiré.");
                return Response.status(200).entity(response).build();
            }

            Otp otp = _otps.get(0);

            User user = userService.getEntity(otp.getUserId());

            user.setPassword(body.password);
            user.setLastPassword(user.getPassword());
            user.setLastPasswordDate(OffsetDateTime.now());

            userService.updateEntity(user);

            // ---------------------------------------------------------------------------------------- //
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("Customer")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            otp.setUsedAt(OffsetDateTime.now());
            otpService.createOne(otp);

            // Notification service : send OTP
            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            return Response.status(200).entity(response).build();
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors du changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer"})
    public Response deleteAccount() {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            User user = userService.getEntity(customerId);

            if (user == null || user.getDeleted()) {
                response.setStatusCode(HttpContextStatus.ERROR_ENTRY_NOT_FOUND);
                response.setStatusMessage("Ce compte n'existe pas.");
                return Response.status(200).entity(response).build();
            }


            // send email confirmation
            Instant expired = Instant.now().plusSeconds(3 * 24 * 60 * 60);

            String token = Jwt.upn(user.getPhone())
                    .groups("Customer-deletion")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();


            emailNotificationService.sendDeletionEmail(user, token);


            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            return Response.status(200).entity(response).build();
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors du changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Customer-deletion"})
    public Response confirmDeleteAccount() {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            User user = userService.getEntity(customerId);

            if (user == null || user.getDeleted()) {
                response.setStatusCode(HttpContextStatus.ERROR_ENTRY_NOT_FOUND);
                response.setStatusMessage("Ce compte n'existe pas.");
                return Response.status(200).entity(response).build();
            }

            // select all shop

            List<Shop> shops = shopService.getAllWithFilterColumn("customerId", customerId);

            for (int i = 0; i < shops.size(); i++) {
                Shop _shop = shops.get(i);
                // select all deliverymen
                List<DeliveryMan> deliverymen = deliveryManService.getAllWithFilterColumn("shopId", _shop.getId());
                deliveryManService.deleteSoftAll(deliverymen.stream().map(DeliveryMan::getId).collect(Collectors.toList()));
                // select all categories
                List<ArticleCategory> categories = articleCategoryService.getAllWithFilterColumn("shopId", _shop.getId());
                articleCategoryService.deleteSoftAll(categories.stream().map(ArticleCategory::getId).collect(Collectors.toList()));
                // select all articles
                List<Article> articles = articleService.getAllWithFilterColumn("shopId", _shop.getId());
                articleService.deleteSoftAll(articles.stream().map(Article::getId).collect(Collectors.toList()));
                // get all order
                List<Order> orders = orderService.getAllWithFilterColumn("shopId", _shop.getId());
                orderService.deleteSoftAll(orders.stream().map(Order::getId).collect(Collectors.toList()));
            }
            shopService.deleteSoftAll(shops.stream().map(Shop::getId).collect(Collectors.toList()));
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("Connexion réussie.");
            return Response.status(200).entity(response).build();
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("Une erreur est survenue lors du changement de mot de passe.");
        }
        return Response.status(200).entity(response).build();
    }

}

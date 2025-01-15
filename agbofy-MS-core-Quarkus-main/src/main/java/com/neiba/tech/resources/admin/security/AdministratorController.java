package com.neiba.tech.resources.admin.security;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.features.IAuthentifiable;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.UserAdmin;
import com.neiba.tech.data.request.AuthRequest;
import com.neiba.tech.data.request.DefineNewPasswordRequest;
import com.neiba.tech.data.request.ForgotPasswordRequest;
import com.neiba.tech.services.UserAdminService;
import com.neiba.tech.services.CloudFileService;
import com.neiba.tech.services.NotificationService;
import io.smallrye.jwt.build.Jwt;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claim;
import org.eclipse.microprofile.jwt.Claims;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import java.time.Instant;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;


@Default
@Path("administrator/security")
@RequestScoped
@Tag(name = "Sécurité admin", description = "Gestion des accès et de l'authentification pour les administrateurs")
public class AdministratorController implements IAuthentifiable<AuthRequest, UserAdmin, UserAdminService> {


    @Inject
    Validator validator;
    @Inject
    UserAdminService service;
    @Inject
    CloudFileService cloudFileService;

    @Inject
    NotificationService notificationService;

    @Inject
    @Claim(standard = Claims.kid)
    String userConnectedId;

    @Path("profile")
    @GET
    @Produces(MediaType.APPLICATION_JSON)
    @Operation(summary = "Connexion au compte.", description = "Permet de se connecter a son compte")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    @RolesAllowed({"Administrator", "Staff"})
    public Response getProfile() {
        ApiResponse<Object> response = new ApiResponse<>();
        try {
            UserAdmin user =
                    service.getEntity(userConnectedId);

            if (user == null)
                throw new Exception("Aucun utilisateur correspondant. ");
            if (!user.getIsActive())
                throw new Exception("Compte non activé.");

            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String group = "Administrator";
            String token = Jwt.upn(user.getEmail())
                    .groups(group)
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();


            response.setStatusCode(200);
            response.setData(Map.of(
                    "accessToken", token,
                    "user", user
            ));
            response.setStatusMessage("Accès accepté");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.setStatusCode(500);
            response.setData(null);
            response.setStatusMessage(ex.getMessage());
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response login(AuthRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            Map<String, Set> violations = new ValidatorFactory<AuthRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(422);
                response.setData(violations);
                response.setStatusMessage("Données invalides");
                return Response.status(200).entity(response).build();
            }

             UserAdmin user =
                    service.getOneEntityByColumnProperty("email", body.login);

            if (user == null)
                throw new Exception("Aucun utilisateur correspondant. ");
            if (!user.getIsActive())
                throw new Exception("Compte non activé.");
            if (!user.getPassword().equals(body.password))
                throw new Exception("Password not match");

            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String group =  "Administrator";
            String token = Jwt.upn(body.login)
                    .groups(group)
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();


            response.setStatusCode(200);
            response.setData(Map.of(
                    "accessToken", token,
                    "user", user
            ));
            response.setStatusMessage("Accès accepté");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.setStatusCode(500);
            response.setData(null);
            response.setStatusMessage(ex.getMessage());
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    public Response requestForgotPassword(ForgotPasswordRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            Map<String, Set> violations = new ValidatorFactory<ForgotPasswordRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(422);
                response.setData(violations);
                response.setStatusMessage("Données invalides");
                return Response.status(200).entity(response).build();
            }

            String line = "email";
            UserAdmin user =
                    service.getOneEntityByColumnProperty(line, body.email);


            if (user == null)
                throw new Exception("Aucun utilisateur correspondant. ");
            if (!user.getIsActive())
                throw new Exception("Compte non activé.");
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String group = "Pre-Administrator";
            String token = Jwt.upn(user.getEmail())
                    .groups(group)
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            // send email with token

            notificationService.sendResetAdminPasswordEmail(user.getEmail(), token);

            response.setStatusCode(200);
            response.setData(null);
            response.setStatusMessage("Un email vous a été envoyé pour réinitialiser votre mot de passe.");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.setStatusCode(500);
            response.setData(null);
            response.setStatusMessage(ex.getMessage());
        }
        return Response.status(200).entity(response).build();
    }

    @Override
    @RolesAllowed({"Pre-Administrator", "Pre-Staff"})
    public Response createNewPassword(DefineNewPasswordRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {

            Map<String, Set> violations = new ValidatorFactory<DefineNewPasswordRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(422);
                response.setData(violations);
                response.setStatusMessage("Données invalides");
                return Response.status(200).entity(response).build();
            }

            UserAdmin user = service.getEntity(userConnectedId);

            if (user == null)
                throw new Exception("Aucun utilisateur correspondant. ");
            if (!user.getIsActive())
                throw new Exception("Compte non activé.");


            user.setPassword(body.password);

            Map<String, Object> updateData = new HashMap<>();
            updateData.put("password", body.password);

            service.updateOne(user.getId(), updateData);


            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String group = "Administrator";
            String token = Jwt.upn(user.getEmail())
                    .groups(group)
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();


            response.setStatusCode(200);
            response.setData(Map.of(
                    "accessToken", token,
                    "user", user
            ));
            response.setStatusMessage("Accès accepté");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.setStatusCode(500);
            response.setData(null);
            response.setStatusMessage(ex.getMessage());
        }
        return Response.status(200).entity(response).build();
    }
}

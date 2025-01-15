package com.neiba.tech.resources.admin.security;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.models.security.Profile;
import com.neiba.tech.data.request.ProfileRequest;
import com.neiba.tech.services.ProfileService;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.openapi.annotations.Operation;
import org.eclipse.microprofile.openapi.annotations.media.Content;
import org.eclipse.microprofile.openapi.annotations.media.Schema;
import org.eclipse.microprofile.openapi.annotations.responses.APIResponse;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;
import org.jboss.resteasy.reactive.RestPath;

import java.util.Map;
import java.util.Set;

@Default
@Path("admin/security/profiles")
@RequestScoped
@RolesAllowed({"Administrator"})
@Tag(name = "Sécurité", description = "Gestion de la sécurité")
public class ProfileResources extends BaseControllerApi<ProfileService> {


    @Inject
    ProfileService profileService;


    @Inject
    Validator validator;

    @Path("edit/{id}")
    @PUT
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Éditer un élément.", description = "Permet d'éditer un élément")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response editElement(@RestPath("id") String id, ProfileRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();
        try {


            Profile entity = profileService.getEntity(id);
            if (entity == null) throw new Exception("Enregistrement non trouvé");


            Map<String, Set> violations = new ValidatorFactory<ProfileRequest>(validator).validateModel(body);
            if (!violations.isEmpty()) {
                throw new Exception("Données invalides");
            }

            Profile entityAlreadyExist = profileService.getOneEntityByColumnProperty("name", body.name);
            if (entityAlreadyExist != null && !entityAlreadyExist.getId().equals(entity.getId()))
                throw new Exception("Enregistrement <<" + body.name + ">> existant");


            entity.setName(body.name);
            entity.setCode(body.code);
            entity.setDescription(body.description);
            entity.setPermissionsIds(body.permissions);

            // entryData.put("tags", body.tags);
            profileService.updateEntity(entity);
            response.setStatusCode(200);
            response.setData(entity);
            response.setStatusMessage("Data");
        } catch (Exception ex) {
            response.setStatusCode(500);
            response.setData(null);
            response.setStatusMessage(ex.getMessage());
        }
        return Response.status(200).entity(response).build();
    }

    @Path("create")
    @POST
    @Produces(MediaType.APPLICATION_JSON)
    @Consumes(MediaType.APPLICATION_JSON)
    @Operation(summary = "Créer un élément.", description = "Permet de créer un élément")
    @APIResponse(responseCode = "200", description = "success", content = {@Content(mediaType = "application/json", schema = @Schema(implementation = ApiResponse.class))})
    public Response createElement(ProfileRequest body) {

        ApiResponse<Object> response = new ApiResponse<>();
        try {

            Map<String, Set> violations = new ValidatorFactory<ProfileRequest>(validator).validateModel(body);
            if (!violations.isEmpty()) {
                throw new Exception("Données invalides");
            }

            Profile entity = profileService.getOneEntityByColumnProperty("name", body.name);
            if (entity != null) throw new Exception();


            entity = new Profile();
            entity.setName(body.name);
            entity.setCode(body.code);
            entity.setDescription(body.description);
            entity.setPermissionsIds(body.permissions);

            entity.setId(profileService.createOne(entity));
            response.setStatusCode(200);
            response.setData(entity);
            response.setStatusMessage("Data");
        } catch (Exception ex) {
            response.setStatusCode(500);
            response.setData(null);
            response.setStatusMessage(ex.getMessage());
        }
        return Response.status(200).entity(response).build();
    }


}

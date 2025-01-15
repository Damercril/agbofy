package com.neiba.tech.resources.admin.security;

import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.services.PermissionService;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.ws.rs.Path;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;


@Default
@Path("admin/security/permissions")
@RequestScoped
@RolesAllowed({"Administrator"})
@Tag(name = "Sécurité", description = "Gestion de la sécurité")
public class PermissionResources extends BaseControllerApi<PermissionService> {


    @Inject
    PermissionService permissionService;



}

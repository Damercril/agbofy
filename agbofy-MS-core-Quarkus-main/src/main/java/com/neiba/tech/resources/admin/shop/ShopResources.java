package com.neiba.tech.resources.admin.shop;

import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.services.ShopService;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

@Default
@Path("admin/shops")
@RequestScoped
@RolesAllowed({"Administrator"})
@Tag(name = "Boutiques", description = "Gestion des boutiques")
public class ShopResources extends BaseControllerApi<ShopService> {

    @Inject
    Validator validator;
}

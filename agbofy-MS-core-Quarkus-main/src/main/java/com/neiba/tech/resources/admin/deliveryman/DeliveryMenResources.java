package com.neiba.tech.resources.admin.deliveryman;

import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.services.DeliveryManService;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

@Default
@Path("admin/deliverymen")
@RequestScoped
@RolesAllowed({"Administrator"})
@Tag(name = "Livreur", description = "Gestion des livreurs")
public class DeliveryMenResources extends BaseControllerApi<DeliveryManService> {

    @Inject
    Validator validator;
}

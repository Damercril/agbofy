package com.neiba.tech.resources.admin.pricing;

import com.neiba.tech.core.features.BaseControllerApi;
import com.neiba.tech.services.SubscriptionService;
import jakarta.annotation.security.RolesAllowed;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

@Default
@Path("admin/pricing/subscriptions")
@RequestScoped
@RolesAllowed({"Administrator"})
@Tag(name = "Pricing", description = "Gestion du pricing")
public class SubscriptionsResources extends BaseControllerApi<SubscriptionService> {

    @Inject
    Validator validator;
}

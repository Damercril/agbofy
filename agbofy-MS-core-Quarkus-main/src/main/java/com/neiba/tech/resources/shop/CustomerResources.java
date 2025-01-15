package com.neiba.tech.resources.shop;

import com.neiba.tech.core.ValidatorFactory;
import com.neiba.tech.core.commons.HttpContextStatus;
import com.neiba.tech.core.features.shop.INewCustomerManageFeature;
import com.neiba.tech.data.ApiResponse;
import com.neiba.tech.data.enums.VERIFICATION_STATE;
import com.neiba.tech.data.models.User;
import com.neiba.tech.data.request.shop.CustomerRegistrationRequest;
import com.neiba.tech.services.AddressService;
import com.neiba.tech.services.ShopService;
import com.neiba.tech.services.UserAdminService;
import com.neiba.tech.services.UserService;
import io.smallrye.jwt.build.Jwt;
import jakarta.enterprise.context.RequestScoped;
import jakarta.enterprise.inject.Default;
import jakarta.inject.Inject;
import jakarta.validation.Validator;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Response;
import org.eclipse.microprofile.jwt.Claims;
import org.eclipse.microprofile.openapi.annotations.tags.Tag;

import java.time.Instant;
import java.util.List;
import java.util.Map;
import java.util.Set;


@Default
@Path("shop/customer")
@RequestScoped
@Tag(
        name = "Customer Management",
        description = "Gestion des nouveaux marchands ( creation, et creation de boutique )"
)
public class CustomerResources implements INewCustomerManageFeature {

    @Inject
    ShopService shopService;


    @Inject
    UserAdminService userAdminService;

    @Inject
    UserService userService;

    @Inject
    AddressService addressService;

    @Inject
    Validator validator;


    @Override
    public Response customerRegistration(CustomerRegistrationRequest body) {
        ApiResponse<Object> response = new ApiResponse<>();

        try {
            Map<String, Set> violations = new ValidatorFactory<CustomerRegistrationRequest>(validator).validateModel(body);

            if (!violations.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData(violations);
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            List<User> _users = userService.getAllWithFilterColumn("phone", body.phone);

            if (!_users.isEmpty()) {
                response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                response.setData("Le numéro de téléphone est déjà utilisé");
                response.setStatusMessage("ERROR_DATA_NOT_VALID");
                return Response.status(200).entity(response).build();
            }

            if (body.email != null && !body.email.isEmpty()) {
                _users = userService.getAllWithFilterColumn("email", body.email);
                if (!_users.isEmpty()) {
                    response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
                    response.setData("Cette adresse email est déjà utilisée");
                    response.setStatusMessage("ERROR_DATA_NOT_VALID");
                    return Response.status(200).entity(response).build();
                }
            }

            User user = new User();
            user.setFirstName(body.name);
            user.setEmail(body.email);
            user.setPhone(body.phone);
            user.setPassword(body.password);
            user.setVerificationState(VERIFICATION_STATE.APPROVED);

            user.setId(userService.createOne(user));
            Instant expired = Instant.now().plusSeconds(10 * 365 * 24 * 60 * 60);

            String token = Jwt.upn(body.phone)
                    .groups("Customer")
                    .claim(Claims.kid, user.getId())
                    .expiresAt(expired).sign();

            response.setData(token);
            response.setStatusCode(HttpContextStatus.SUCCESS_OPERATION);
            response.setStatusMessage("SUCCESS_OPERATION");
            return Response.status(200).entity(response).build();
        } catch (Exception e) {
            response.setStatusCode(HttpContextStatus.ERROR_DATA_NOT_VALID);
            response.setData(e.getMessage());
            response.setStatusMessage("ERROR_DATA_NOT_VALID");
        }
        return Response.status(200).entity(response).build();
    }
}

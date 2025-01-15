package com.neiba.tech.data.request.shop;

import jakarta.validation.constraints.NotNull;
import org.eclipse.microprofile.openapi.annotations.media.Schema;

import java.util.List;

public class ShopHoursRequest {
    @NotNull
    @Schema(description = "La liste des heures d'ouverture de la boutique. 1 pour lundi, 2 pour mardi, 3 pour mercredi, 4 pour jeudi, 5 pour vendredi, 6 pour samedi et 7 pour dimanche.")
    public List<OpenHoursRequest> openHours;
}

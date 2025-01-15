package com.neiba.tech.data.request.shop;

import jakarta.validation.constraints.NotNull;
import org.eclipse.microprofile.openapi.annotations.media.Schema;

import java.util.List;

public class OpenHoursRequest {
    @NotNull
    @Schema(description = "Index of the day  représente le jour de la semaine,1 pour lundi, 2 pour mardi, 3 pour mercredi, 4 pour jeudi, 5 pour vendredi, 6 pour samedi et 7 pour dimanche.")
    public Integer dayIndex;

    @NotNull
    @Schema(description = "Heure d'ouverture et de fermeture de la boutique")
    public ShopTimeRequest times;
}

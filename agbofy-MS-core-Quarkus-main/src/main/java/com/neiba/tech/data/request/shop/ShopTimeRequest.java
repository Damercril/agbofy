package com.neiba.tech.data.request.shop;

import jakarta.validation.constraints.NotNull;
import org.eclipse.microprofile.openapi.annotations.media.Schema;

public class ShopTimeRequest {
    @NotNull
    @Schema(description = "Heure de début au format 24h ex : 08")
    public Integer startHour;
    @NotNull
    @Schema(description = "Minute de début ex : 30")
    public Integer startMinute;
    @NotNull
    @Schema(description = "Heure de fin au format 24h ex : 18")
    public Integer endHour;
    @NotNull
    @Schema(description = "Minute de fin ex : 30")
    public Integer endMinute;
}

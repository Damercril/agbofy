package com.neiba.tech.data.enums;

import org.eclipse.microprofile.openapi.annotations.media.Schema;

public enum USER_CATEGORY {
    ALL,
    @Schema(description = "Clients avec des commandes déjà livrées.")
    ALREADY_DELIVERED,
    @Schema(description = "Clients avec des commandes en cours de traitement.")
    COMMAND_PROCESSING,
}

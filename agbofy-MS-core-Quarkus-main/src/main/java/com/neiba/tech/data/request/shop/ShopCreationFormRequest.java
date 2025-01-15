package com.neiba.tech.data.request.shop;

import com.neiba.tech.core.annotations.validators.ValidPhone;
import com.neiba.tech.data.enums.CUSTOMER_SHOPPING_LEVEL;
import com.neiba.tech.data.enums.SHOP_CATEGORY;
import com.neiba.tech.data.enums.USAGE_TYPE;
import jakarta.validation.constraints.NotNull;
import org.jboss.resteasy.reactive.RestForm;
import org.jboss.resteasy.reactive.multipart.FileUpload;

import java.util.List;

public class ShopCreationFormRequest {
    @RestForm
    @NotNull
    public String name;
    @RestForm
    public String about;
    @RestForm
    public String email;
    @RestForm
    @ValidPhone
    public String phone;
    @RestForm
    public String currency;
    @RestForm
    public Double longitude;
    @RestForm
    public Double latitude;
    @RestForm
    public List<String> storeLinks; // format valide nom du store| le lien : ex: amazon|https://amazon.com/monlien, jumia|https://jumia.com/monlien
    @RestForm
    public List<String> socialLinks;// format valide nom du reseau social| le lien : ex: facebook|https://facebook.com/monlien, instagram|https://instagram.com/monlien

    @RestForm
    public CUSTOMER_SHOPPING_LEVEL level;
    @RestForm
    public String otherSalePlatform;

    @RestForm
    public SHOP_CATEGORY category;
    @RestForm
    public USAGE_TYPE usageType;

    @RestForm
    public FileUpload splashScreenImage;
    @RestForm
    public FileUpload faviconImage;
    @RestForm
    public FileUpload logoImage;

    @RestForm
    public String splashColorText;
    public String copyRightText;

    @RestForm
    public String splashColorSurface;
    @RestForm
    public String lightPrimaryColorText;
    @RestForm
    public String lightPrimaryColorSurface;

    @RestForm
    public String lightSecondaryColorText;

    @RestForm
    public String lightSecondaryColorSurface;

    @RestForm
    public String lightTernaryColorText;

    @RestForm
    public String lightTernaryColorSurface;


    @RestForm
    public String lightErrorColorText;

    @RestForm
    public String lightErrorColorSurface;
    @RestForm
    public String darkPrimaryColorText;

    @RestForm
    public String darkPrimaryColorSurface;

    @RestForm
    public String darkSecondaryColorText;

    @RestForm
    public String darkSecondaryColorSurface;

    @RestForm
    public String darkTernaryColorText;

    @RestForm
    public String darkTernaryColorSurface;


    @RestForm
    public String darkErrorColorText;

    @RestForm
    public String darkErrorColorSurface;

    @RestForm
    public Integer maintenanceMode;


}

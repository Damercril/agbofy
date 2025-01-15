package com.neiba.tech.data.request.shop;

import com.neiba.tech.core.annotations.validators.ValidPhone;
import com.neiba.tech.data.enums.CUSTOMER_SHOPPING_LEVEL;
import com.neiba.tech.data.enums.SHOP_CATEGORY;
import com.neiba.tech.data.enums.USAGE_TYPE;
import jakarta.validation.constraints.NotNull;

import java.util.List;

public class ShopCreationRequest {
    @NotNull
    public String name;
    public String about;
    public String email;

    @ValidPhone
    public String phone;
    public String currency;
    public Long longitude;
    public Long latitude;
    public List<String> storeLinks; // format valide nom du store| le lien : ex: amazon|https://amazon.com/monlien, jumia|https://jumia.com/monlien
    public List<String> socialLinks;// format valide nom du reseau social| le lien : ex: facebook|https://facebook.com/monlien, instagram|https://instagram.com/monlien

    public CUSTOMER_SHOPPING_LEVEL level;
    public String otherSalePlatform;

    public SHOP_CATEGORY category;
    public USAGE_TYPE usageType;

}

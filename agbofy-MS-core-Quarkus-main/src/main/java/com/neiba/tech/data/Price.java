package com.neiba.tech.data;


import java.io.Serializable;

/**
 * ### Price : Object
 * price: Double (Prix)
 * discount: Double | null (Prix reduit)
 * currency: String (Code de la monaie)
 * ```js
 * // sans discount (Prix 1.290 Cfa)
 * {
 * price : 1290,
 * discount : null, // pas de de discount
 * currency : "XOF" // Cfa afrique de l'ouest
 * }
 * // Avec discount (Prix 500 Cfa)
 * {
 * price : 1290,
 * discount : 500, // nouveau prix
 * currency : "XOF" // Cfa afrique de l'ouest
 * }
 * // Avec discount (Prix gratuit)
 * {
 * price : 1290,
 * discount : 0, // 0F donc gratuit
 * currency : "XOF" // Cfa afrique de l'ouest
 * }
 * // Erreur de prix
 * {
 * price : -1290,  // inferieur a 0, on prend la valeur absolue du prix, donc le prix est a abs(-1290) => 1290 Cfa
 * discount : null, // 0F donc gratuit
 * currency : "XOF" // Cfa afrique de l'ouest
 * }
 * // Erreur de discount
 * {
 * price : 1290,
 * discount : -1000, // inferieur a 0, on prend la valeur absolue du discount, donc le discount est a abs(-1000) => 1000 Cfa
 * currency : "XOF" // Cfa afrique de l'ouest
 * }
 * ```
 */
public class Price  implements Serializable {

    private Integer price;
    private Integer discount;
    private String currency;

    public Price() {
    }

    public Price(Integer price, Integer discount, String currency) {
        this.price = price;
        this.discount = discount;
        this.currency = currency;
    }

    public Integer getPrice() {
        return price;
    }

    public void setPrice(Integer price) {
        if (price < 0) {
            price = Math.abs(price);
        }
        this.price = price;
    }

    public Integer getDiscount() {
        return discount;
    }

    public void setDiscount(Integer discount) {
        if (discount < 0) {
            discount = Math.abs(discount);
        }
        this.discount = discount;
    }

    public String getCurrency() {
        return currency;
    }

    public void setCurrency(String currency) {
        if (currency == null || currency.isEmpty()) {
            currency = "XOF";
        }
        this.currency = currency;
    }
}

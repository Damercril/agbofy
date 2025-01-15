package com.neiba.tech.data;


import java.io.Serializable;

/**
 * 		- image: String (Url de l'image centrée | Défaut url du logo  | 512x512)
 * 		- text: Color
 * 		- surface: Color
 * 		- copyright: LocalizedString
 */
public class Splash implements Serializable {
    private String image;
    private String text;
    private String surface;
    private LocalizedString copyRight;

    public Splash() {
    }

    public Splash(String image, String text, String surface, LocalizedString copyRight) {
        this.image = image;
        this.text = text;
        this.surface = surface;
        this.copyRight = copyRight;
    }

    public String getImage() {
        return image;
    }

    public String getText() {
        return text;
    }

    public String getSurface() {
        return surface;
    }

    public LocalizedString getCopyRight() {
        return copyRight;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public void setText(String text) {
        this.text = text;
    }

    public void setSurface(String surface) {
        this.surface = surface;
    }

    public void setCopyRight(LocalizedString copyRight) {
        this.copyRight = copyRight;
    }
}

package com.neiba.tech.data;

import java.io.Serializable;

/**
 * 		- color: Map<String,Color> (Primary Color)
 *  * 				- text: Color
 *  * 				- surface: Color
 */
public class ThemeItem implements Serializable {
    private String text;
    private String surface;

    public ThemeItem() {
    }

    public ThemeItem(String text, String surface) {
        this.text = text;
        this.surface = surface;
    }

    public String getText() {
        return text;
    }

    public String getSurface() {
        return surface;
    }

    public void setText(String text) {
        this.text = text;
    }

    public void setSurface(String surface) {
        this.surface = surface;
    }


}

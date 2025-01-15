package com.neiba.tech.data;

import java.io.Serializable;

/**
 * 		- light:Map<String, Object> (Light theme)
 * 			- color: ThemeItem
 * 			- secondary:ThemeItem
 * 			- tenary: ThemeItem
 * 		- dark: Map<String, Object> (Dark theme)
 * 			- color: ThemeItem
 * 			- secondary: ThemeItem
 * 			- tenary: ThemeItem
 */
public class Theme  implements Serializable {
    private ThemeItem primary;
    private ThemeItem secondary;
    private ThemeItem ternary;
    private ThemeItem error;

    public Theme() {
    }

    public Theme(ThemeItem error, ThemeItem primary, ThemeItem secondary, ThemeItem ternary) {
        this.error = error;
        this.primary = primary;
        this.secondary = secondary;
        this.ternary = ternary;
    }

    public ThemeItem getError() {
        return error;
    }

    public void setError(ThemeItem error) {
        this.error = error;
    }

    public ThemeItem getPrimary() {
        return primary;
    }

    public void setPrimary(ThemeItem primary) {
        this.primary = primary;
    }

    public ThemeItem getSecondary() {
        return secondary;
    }

    public void setSecondary(ThemeItem secondary) {
        this.secondary = secondary;
    }

    public ThemeItem getTernary() {
        return ternary;
    }

    public void setTernary(ThemeItem ternary) {
        this.ternary = ternary;
    }


}

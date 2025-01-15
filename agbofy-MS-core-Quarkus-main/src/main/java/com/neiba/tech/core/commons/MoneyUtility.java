package com.neiba.tech.core.commons;

import java.text.DecimalFormat;
import java.text.DecimalFormatSymbols;

public class MoneyUtility {
    static public String groupSeparator(String money) {
        DecimalFormat format = new DecimalFormat();
        //custom symbol
        DecimalFormatSymbols customSymbols = new DecimalFormatSymbols();
        customSymbols.setGroupingSeparator('.');
        customSymbols.setDecimalSeparator(',');
        format.setDecimalFormatSymbols(customSymbols);

        return format.format(Math.round(Double.parseDouble(money)));
    }
}

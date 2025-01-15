package com.neiba.tech.core.commons;

import java.io.File;
import java.util.Calendar;

public interface IArchive {
    String getCurrentPath(String serverFolder);

    default String getCurrentBaseDir() {
        String currentYearDate = "" + Calendar.getInstance().get(Calendar.YEAR);
        String currentMonthDate = "" + Calendar.getInstance().get(Calendar.MONTH);
        return currentYearDate + File.separator + currentMonthDate;
    }

}

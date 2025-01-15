package com.neiba.tech.data.models;

import java.io.Serializable;

public class JobHour implements Serializable {

    // day index 0-6 (0 = sunday, 1 = monday, 2 = tuesday, 3 = wednesday, 4 = thursday, 5 = friday, 6 = saturday)
    private Integer day;
    // format 24h ex : 08:00
    private String open;
    // format 24h ex : 18:00
    private String close;

    public JobHour() {
    }

    public JobHour(Integer day, String open, String close) {
        this.day = day;
        this.open = open;
        this.close = close;
    }

    public Integer getDay() {
        return day;
    }

    public void setDay(Integer day) {
        this.day = day;
    }

    public String getOpen() {
        return open;
    }

    public void setOpen(String open) {
        this.open = open;
    }

    public String getClose() {
        return close;
    }

    public void setClose(String close) {
        this.close = close;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        JobHour that = (JobHour) o;
        return day.equals(that.day);
    }
}

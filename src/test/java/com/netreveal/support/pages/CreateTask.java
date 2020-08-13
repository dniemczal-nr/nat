package com.netreveal.support.pages;

import org.apache.commons.lang3.time.DateUtils;

import java.text.SimpleDateFormat;
import java.util.Date;

public class CreateTask {
    private String description = "";
    private String dueDateTime = "";
    private String reminder = "";

    public void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "description":
                description = value;
                break;
            case "due date time":
                if (value.toLowerCase().contains("today")) {
                    String pattern = "dd/MM/yyyy";
                    SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
                    value = value.replace("Today", simpleDateFormat.format(new Date()));
                }
                if (value.matches(".*Now\\+\\d{2}m\\d{2}s$")) {
                    SimpleDateFormat formatter = new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");
                    Date targetTime = new Date();
                    targetTime = DateUtils.addMinutes(targetTime, extractMinutesFromValue(value));
                    targetTime = DateUtils.addSeconds(targetTime, extractSecondsFromValue(value));
                    String time = formatter.format(targetTime);
                    value = value.replaceAll(".*Now\\+\\d{2}m\\d{2}s$", time);
                }
                dueDateTime = value;
                break;
            case "reminder":
                reminder = value;
                break;
            default:
                break;
        }
    }

    public String getDescription() {
        return description;
    }

    public String getDueDateTime() {
        return dueDateTime;
    }

    public String getReminder() {
        return reminder;
    }

    private int extractSecondsFromValue(String value) {
        String pattern = "(.*)(\\d{2})(s)";
        value = value.replaceAll(pattern, "$2");
        return Integer.parseInt(value.substring(0, 2));
    }

    private int extractMinutesFromValue(String value) {
        String pattern = "(.*)(\\d{2})(m)";
        value = value.replaceAll(pattern, "$2");
        return Integer.parseInt(value.substring(0, 2));
    }
}

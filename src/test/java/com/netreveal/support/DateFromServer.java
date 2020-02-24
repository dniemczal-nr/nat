package com.netreveal.support;

import com.util.Constants;

import java.time.Duration;
import java.time.LocalDateTime;

public class DateFromServer {

    public String getTime() {
        LocalDateTime date = LocalDateTime.now();
        LocalDateTime fixedDate = date.plus(Duration.ofHours(Constants.TIME_DIFFERENCE));
        return returnDateWithTimeFormatted(fixedDate);
    }

    private String returnDateWithTimeFormatted(LocalDateTime dateTime) {
        String[] dateAndTime = dateTime.toString().split("T");
        String[] dateArray = dateAndTime[0].split("-");
        String time = dateAndTime[1].substring(0,5);
        StringBuilder result = new StringBuilder();
        int arrayLength = dateArray.length - 1;
        for (int i = arrayLength; i >= 0;i--) {
            result.append('-').append(dateArray[i]);
        }
        String s = result.toString().substring(1);
        return  s + " " + time;
    }

    public void saveDateToCommonContainer() {
        CommonDataContainer  cDC = CommonDataContainer.getInstance();
        cDC.putValue("timeSaved",getTime());
    }

    public static String getSavedDateFromCommonContainer() {
        CommonDataContainer  cDC = CommonDataContainer.getInstance();
        return cDC.getValue("timeSaved").substring(0,10);
    }

    public static String getSavedOnlyDateFromCommonContainer() {
        return getSavedDateFromCommonContainer().substring(0, 10);
    }



}

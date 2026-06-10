package com.util;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class DateUtil {

    public static String getTomorrowDateTimeString() {
        return LocalDateTime.now().plusDays(1).format(DateTimeFormatter.ofPattern("dd/MM/yyyy, HH:mm:ss"));
    }

    public static String getCurrentDateAndTime() {
        return java.time.LocalDate.now().getYear()
                + java.time.LocalTime.now().format(java.time.format.DateTimeFormatter.ofPattern("HHmmss"))
                + java.util.concurrent.ThreadLocalRandom.current().nextInt(100, 1000);
    }
}
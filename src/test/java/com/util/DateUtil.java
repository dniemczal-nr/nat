package com.util;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.format.ResolverStyle;
import java.util.Locale;

public class DateUtil {

    public static String getTomorrowDateTimeString() {
        return LocalDateTime.now().plusDays(1).format(DateTimeFormatter.ofPattern("dd/MM/yyyy, HH:mm:ss"));
    }

    public static String getCurrentDateAndTime() {
        return java.time.LocalDate.now().getYear()
                + java.time.LocalTime.now().format(java.time.format.DateTimeFormatter.ofPattern("HHmmss"))
                + java.util.concurrent.ThreadLocalRandom.current().nextInt(100, 1000);
    }

    public static String calculateNextDate(String inputDate, long daysToAdd) {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/uuuu", Locale.ENGLISH)
                .withResolverStyle(ResolverStyle.STRICT);

        LocalDate date = LocalDate.parse(inputDate, formatter);
        LocalDate nextDate = date.plusDays(daysToAdd);

        return nextDate.format(formatter);
    }
}
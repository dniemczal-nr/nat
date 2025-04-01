package com.netreveal.glue.projectSpecific.lbgProject.reusable;

import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

public class Get {

    public static String getFiveYearOldDate()
    {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.YEAR, -5); // to get previous year add -1
        Date fiveYearOldDate = cal.getTime();
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy");

        return  format.format(fiveYearOldDate);
    }

    public static String getFutureDateOnly()
    {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DATE, 7);
        Date fiveYearOldDate = cal.getTime();
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy");

        return  format.format(fiveYearOldDate);
    }

    public static String getFutureDate()
    {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DATE, 7);
        Date fiveYearOldDate = cal.getTime();
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");

        return  format.format(fiveYearOldDate);
    }

    public static String get15MinsReminderTime()
    {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.MINUTE, 15);
        Date timeAfterMins = cal.getTime();
        DateFormat readFormat = new SimpleDateFormat( "MMM dd, yyyy hh:mm:ss aa");
        String date=readFormat.format(timeAfterMins);
        Date date1 = null;
        try {
            date1 = readFormat.parse(date);
        } catch (ParseException e) {
            // TODO Auto-generated catch block
            e.printStackTrace();
        }
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy HH:mm");

        return  format.format(date1)+":00";
    }
    public static String getTodayDate()
    {
        Calendar cal = Calendar.getInstance();
        Date fiveYearOldDate = cal.getTime();
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy");

        return  format.format(fiveYearOldDate);
    }
}

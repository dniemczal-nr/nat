package com.netreveal.glue.projectSpecific.lbgProject.reusable;

import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

public class Get {

    public static String GetFiveYearOldDate()
    {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.YEAR, -5); // to get previous year add -1
        Date five_year_old_date = cal.getTime();
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy");

        return  format.format(five_year_old_date);
    }
    public static String GetFutureDateOnly()
    {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DATE, 7);
        Date five_year_old_date = cal.getTime();
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy");

        return  format.format(five_year_old_date);
    }
    public static String GetFutureDate()
    {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.DATE, 7);
        Date five_year_old_date = cal.getTime();
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy HH:mm:ss");

        return  format.format(five_year_old_date);
    }
    public static String Get15minsReminderTime()
    {
        Calendar cal = Calendar.getInstance();
        cal.add(Calendar.MINUTE, 15);
        Date time_after_mins = cal.getTime();
        DateFormat readFormat = new SimpleDateFormat( "MMM dd, yyyy hh:mm:ss aa");
        String date=readFormat.format(time_after_mins);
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
    public static String GetTodayDate()
    {
        Calendar cal = Calendar.getInstance();
        Date five_year_old_date = cal.getTime();
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy");

        return  format.format(five_year_old_date);
    }
}

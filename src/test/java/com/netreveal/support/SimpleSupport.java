package com.netreveal.support;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.*;

import static com.util.Config.*;

public class SimpleSupport {

    private User user;

    public User getUser() {
        return user;
    }

    public void setUser(List<Map<String, String>> list) {
        user = new User();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            user.setValues(field, value);
        }
    }

    public static String getXpathForListOfElementInElement(String webElementId) {
        return ".//table//div[@id='" + webElementId + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + webElementId
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
    }

    private AllAlerts allAlerts;

    public AllAlerts getAllAlerts() {
        return allAlerts;
    }

    public void setAllAlerts(List<Map<String, String>> list) {
        allAlerts = new AllAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allAlerts.setValues(field, value);
        }
    }

    private CreateAlert createAlert;

    public CreateAlert getCreateAlert() {
        return createAlert;
    }

    public void setCreateAlert(List<Map<String, String>> list) {
        createAlert = new CreateAlert();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createAlert.setValues(field, value);
        }
    }

    public Date dateYesterday() {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE, -1);
        return calendar.getTime();
    }

    public Date dateToday() {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE, 0);
        return calendar.getTime();
    }

    public String getDateString(Date date) {
        DateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        return dateFormat.format(date);
    }

    public Date getCurrentTimeStamp() {
        return new java.sql.Timestamp(dateToday().getTime());
    }

    public void sleep(long sleepTimeMillis) {
        long timeout = System.currentTimeMillis() + sleepTimeMillis;
        while (true) {
            if (System.currentTimeMillis() >= timeout) {
                break;
            }
        }
    }

    public static String setUploadDir(String dir) {
        switch (dir) {
            case "SMBD acquisition folder":
                return getNordeaSmbdAcquisitionFolder();
            case "SMBD bin directory":
                return getNordeaSmbdBinDirectory();
            case "SWIFT":
                return getNordeaQaBatchSwiftMessagesDirectory();
            case "SEPA":
                return getNordeaQaBatchSepaMessagesDirectory();
            default:
                throw new IllegalArgumentException();
        }
    }

}
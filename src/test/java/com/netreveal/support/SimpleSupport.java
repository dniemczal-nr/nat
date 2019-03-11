package com.netreveal.support;

import java.util.List;
import java.util.Map;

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

    private RealTimeTransactionAlerts realTimeTransactionAlerts;

    public RealTimeTransactionAlerts getRealTimeTransactionAlerts() {
        return realTimeTransactionAlerts;
    }

    public void setRealTimeTransactionAlerts(List<Map<String, String>> list) {
        realTimeTransactionAlerts = new RealTimeTransactionAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            realTimeTransactionAlerts.setValues(field, value);
        }
    }

    private RealTimeAlertDetails realTimeAlertDetails;

    public RealTimeAlertDetails getRealTimeAlertDetails() {
        return realTimeAlertDetails;
    }

    public void setRealTimeAlertDetails(List<Map<String, String>> list) {
        realTimeAlertDetails = new RealTimeAlertDetails();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            realTimeAlertDetails.setValues(field, value);
        }
    }

    private AssignTo assignTo;

    public AssignTo getAssignTo() {
        return assignTo;
    }

    public void setAssignTo(List<Map<String, String>> list) {
        assignTo = new AssignTo();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            assignTo.setValues(field, value);
        }
    }

    public static String getXpathForListOfElementInElement(String webElementId) {
        return  ".//table//div[@id='" + webElementId + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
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
}
package com.netreveal.common.support;

import java.util.List;
import java.util.Map;

public class SimpleSupport {

    private NetRevealUser netRevealUser;

    public NetRevealUser getNetRevealUser() {
        return netRevealUser;
    }

    public void setNetRevealUser(List<Map<String, String>> list) {
        netRevealUser = new NetRevealUser();
        for (int i = 0; i < list.size(); i++) {
            String field = list.get(i).get("field");
            String value = list.get(i).get("value");
            netRevealUser.setValues(field, value);
        }
    }

    private RealTimeTransactionAlerts realTimeTransactionAlerts;

    public RealTimeTransactionAlerts getRealTimeTransactionAlerts() {
        return realTimeTransactionAlerts;
    }

    public void setRealTimeTransactionAlerts(List<Map<String, String>> list) {
        realTimeTransactionAlerts = new RealTimeTransactionAlerts();
        for (int i = 0; i < list.size(); i++) {
            String field = list.get(i).get("field");
            String value = list.get(i).get("value");
            realTimeTransactionAlerts.setValues(field, value);
        }
    }

    private RealTimeAlertDetails realTimeAlertDetails;

    public RealTimeAlertDetails getRealTimeAlertDetails() {
        return realTimeAlertDetails;
    }

    public void setRealTimeAlertDetails(List<Map<String, String>> list) {
        realTimeAlertDetails = new RealTimeAlertDetails();
        for (int i = 0; i < list.size(); i++) {
            String field = list.get(i).get("field");
            String value = list.get(i).get("value");
            realTimeAlertDetails.setValues(field, value);
        }
    }

    private AssignTo assignTo;

    public AssignTo getAssignTo() {
        return assignTo;
    }

    public void setAssignTo(List<Map<String, String>> list) {
        assignTo = new AssignTo();
        for (int i = 0; i < list.size(); i++) {
            String field = list.get(i).get("field");
            String value = list.get(i).get("value");
            assignTo.setValues(field, value);
        }
    }
}

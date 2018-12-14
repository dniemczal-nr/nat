package com.netreveal.common.support;

import com.netreveal.v6_1.pages.NetRevealAssignAlertPageV6_1;

import java.util.List;
import java.util.Map;

public class SimpleSupport {

    private NetRevealUser netRevealUser;

    public NetRevealUser getNetRevealUser() {
        return netRevealUser;
    }

    public void setNetRevealUser(List<Map<String, String>> list) {
        netRevealUser = new NetRevealUser();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            netRevealUser.setValues(field, value);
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
}

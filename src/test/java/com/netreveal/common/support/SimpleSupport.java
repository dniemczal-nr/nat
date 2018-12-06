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

    private NewRealTimeAlerts newRealTimeAlerts;

    public NewRealTimeAlerts getNewRealTimeAlerts() {
        return newRealTimeAlerts;
    }

    public void setNewRealTimeAlerts(List<Map<String, String>> list) {
        newRealTimeAlerts = new NewRealTimeAlerts();
        for (int i = 0; i < list.size(); i++) {
            String field = list.get(i).get("field");
            String value = list.get(i).get("value");
            newRealTimeAlerts.setValues(field, value);
        }
    }
}

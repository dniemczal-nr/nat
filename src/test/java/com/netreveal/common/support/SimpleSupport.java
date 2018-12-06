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

    private RealTimeAlertsNew realTimeAlertsNew;

    public RealTimeAlertsNew getRealTimeAlertsNew() {
        return realTimeAlertsNew;
    }

    public void setRealTimeAlertsNew(List<Map<String, String>> list) {
        realTimeAlertsNew = new RealTimeAlertsNew();
        for (int i = 0; i < list.size(); i++) {
            String field = list.get(i).get("field");
            String value = list.get(i).get("value");
            realTimeAlertsNew.setValues(field, value);
        }
    }
}

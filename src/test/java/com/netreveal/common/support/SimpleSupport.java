package com.netreveal.common.support;

import java.util.Date;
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
            if (field.equals("Login")) {
                netRevealUser.setValues(field, value + new Date().getTime());
            } else {
                netRevealUser.setValues(field, value);
            }
        }
    }
}

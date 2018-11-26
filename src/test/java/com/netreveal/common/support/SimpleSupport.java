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
            StringBuilder stringBuilder = new StringBuilder(value);
            if (field.equals("Login")) {
                stringBuilder.append(String.format("%1$tY%1$tm%1$td%1$tH%1$tM%1$tS", new Date()));
                netRevealUser.setValues(field, stringBuilder.toString());
            } else {
                netRevealUser.setValues(field, value);
            }
        }
    }
}

package com.netreveal.support;

import java.util.HashMap;
import java.util.Iterator;

public class AllAlerts {
    private String typeSubType;
    private String alertSource;
    private String searchAlertId;
    private String dateFrom;

    void setValues(String field, String value) {
        switch (field) {
            case "Type/Sub-Type":
                typeSubType = value;
                break;
            case "Alert Source":
                alertSource = value;
                break;
            case "Alert ID":
                searchAlertId = value;
                break;
            case "Date From":
                dateFrom = value;
                break;
            default:
                break;
        }
    }

    public void removeEntriesNotForUse(HashMap mp) {
        Iterator it = mp.entrySet().iterator();
        while (it.hasNext()) {
            HashMap.Entry pair = (HashMap.Entry) it.next();
            if (pair.getValue() == null) {
                mp.remove(pair);
            }
            it.remove();
        }
    }

    public String getTypeSubType() {
        return typeSubType;
    }

    public String getAlertSource() {
        return alertSource;
    }

    public String getSearchAlertId() {
        return searchAlertId;
    }

    public String getDateFrom() {
        return dateFrom;
    }
}

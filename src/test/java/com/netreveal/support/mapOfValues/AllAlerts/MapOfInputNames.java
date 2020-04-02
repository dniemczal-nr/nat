package com.netreveal.support.mapOfValues.AllAlerts;

import java.util.HashMap;
import java.util.Map;

public class MapOfInputNames {

    private static Map<String,String> MAP_OF_NAMES;

    static {
        MAP_OF_NAMES = new HashMap<>();
        MAP_OF_NAMES.put("Type/Sub-Type","DOMAIN_ID");
        MAP_OF_NAMES.put("Alert Source","SOURCE_SYSTEM");
        MAP_OF_NAMES.put("Data Source","AT_DATASOURCE_ID");
        MAP_OF_NAMES.put("Alert ID","ALERT_IDENTIFIER");
        MAP_OF_NAMES.put("Party Type","SUBJECT_SOURCE");
        MAP_OF_NAMES.put("Active/Inactive","ACTIVE_FLAG");
        MAP_OF_NAMES.put("Status","STATUS_ID");
        MAP_OF_NAMES.put("Subject","SUBJECT_SOURCE");
        MAP_OF_NAMES.put("Case Name","CASE_NAME");
    }

    public static Map<String, String> getMapOfNames() {
        return MAP_OF_NAMES;
    }
}

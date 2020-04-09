package com.netreveal.support.mapOfValues.AllAlerts;

import java.util.HashMap;
import java.util.Map;

public class MapOfMassAction {

    private static final Map<String,String> MAP_OF_SELECTS_NAMES;

    static {
        MAP_OF_SELECTS_NAMES = new HashMap<>();
        MAP_OF_SELECTS_NAMES.put("Action","ACTION_CODE");
        MAP_OF_SELECTS_NAMES.put("Reason","REASON_CODE");
        MAP_OF_SELECTS_NAMES.put("Comment","COMMENT");
    }

    public static Map<String, String> getMapOfSelectsNames() {
        return MAP_OF_SELECTS_NAMES;
    }
}

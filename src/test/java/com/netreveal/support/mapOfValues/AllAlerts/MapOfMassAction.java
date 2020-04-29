package com.netreveal.support.mapOfValues.AllAlerts;

import java.util.HashMap;
import java.util.Map;

public class MapOfMassAction {

    private static final Map<String,String> MAP_OF_SELECTS_NAMES;
    private static final Map<String,String> MAP_OF_TITLES;

    static {
        MAP_OF_SELECTS_NAMES = new HashMap<>();
        MAP_OF_SELECTS_NAMES.put("Action","ACTION_CODE");
        MAP_OF_SELECTS_NAMES.put("Reason","REASON_CODE");
        MAP_OF_SELECTS_NAMES.put("Comment","COMMENT");

        MAP_OF_TITLES = new HashMap<>();
        MAP_OF_TITLES.put("Add Note","Attach new Note to selected alert(s)");
        MAP_OF_TITLES.put("Send Email","Send Email");
    }

    public static Map<String, String> getMapOfSelectsNames() {
        return MAP_OF_SELECTS_NAMES;
    }

    public static Map<String, String> getMapOfTitles() {
        return MAP_OF_TITLES;
    }
}

package com.netreveal.support.mapOfValues.AlertDetails;

import java.util.HashMap;
import java.util.Map;

public class MapOfAssembleAndView {

    private static final Map<String,String> MAP_OF_ANCHOR_TITLES;

    static {
        MAP_OF_ANCHOR_TITLES = new HashMap<>();
        MAP_OF_ANCHOR_TITLES.put("Tasks","Alert Tasks");
        MAP_OF_ANCHOR_TITLES.put("Audit Log","Alert Audit Log");
    }

    public static Map<String, String> getMapOfAnchorTitles() {
        return MAP_OF_ANCHOR_TITLES;
    }

}

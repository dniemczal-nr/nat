package com.netreveal.support.mapOfValues.NewCase;

import java.util.HashMap;
import java.util.Map;

public class MapOfInputNames {

    private static Map<String,String> MAP_OF_NAMES;

    static {
        MAP_OF_NAMES = new HashMap<>();
        MAP_OF_NAMES.put("Type/Sub-Type","DOMAIN_ID");
        MAP_OF_NAMES.put("Description","CASE_DESCRIPTION");
        MAP_OF_NAMES.put("Name","CASE_NAME");
        MAP_OF_NAMES.put("Organization Unit","ORGANIZATION_UNIT");
        MAP_OF_NAMES.put("Alternative Identifier","ALTERNATE_CASE_ID");
    }

    public static Map<String, String> getMapOfNames() {
        return MAP_OF_NAMES;
    }
}

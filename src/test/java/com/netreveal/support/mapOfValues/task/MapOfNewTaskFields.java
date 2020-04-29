package com.netreveal.support.mapOfValues.task;

import java.util.HashMap;
import java.util.Map;

public class MapOfNewTaskFields {
    private static final Map<String, String> MAP_OF_NEW_TASK_NAMES;

    static {
        MAP_OF_NEW_TASK_NAMES = new HashMap<>();
        MAP_OF_NEW_TASK_NAMES.put("Description","DESCRIPTION");
        MAP_OF_NEW_TASK_NAMES.put("Due Date","DUEDATE");
        MAP_OF_NEW_TASK_NAMES.put("Status","STATUS_ID");
        MAP_OF_NEW_TASK_NAMES.put("Priority","PRIORITY");
    }

    public static Map<String, String> getMapOfNewTaskNames() {
        return MAP_OF_NEW_TASK_NAMES;
    }
}

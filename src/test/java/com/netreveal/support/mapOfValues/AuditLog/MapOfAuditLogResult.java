package com.netreveal.support.mapOfValues.AuditLog;

import java.util.HashMap;
import java.util.Map;

public class MapOfAuditLogResult {

    private static Map<String,String> MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES;

    static {
        MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES = new HashMap<>();
        MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES.put("Date","ActionDate");
        MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES.put("Action","Action");
        MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES.put("Comment","Comment");
        MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES.put("Performed By","PerformedBy");
        MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES.put("From Status","FromStatus");
        MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES.put("To Status","ToStatus");
        MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES.put("Reason","Reason");
    }

    public static Map<String, String> getMapOfAuditLogResultCellsClasses() {
        return MAP_OF_AUDIT_LOG_RESULT_CELLS_CLASSES;
    }
}

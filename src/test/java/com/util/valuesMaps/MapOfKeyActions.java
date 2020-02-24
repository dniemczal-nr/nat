package com.util.valuesMaps;

import java.util.HashMap;
import java.util.Map;

public class MapOfKeyActions {

    public static final Map<String,String> MAP_OF_CASES;
    public static final Map<String,String> MAP_OF_ALERTS;

    static {
        MAP_OF_ALERTS = new HashMap<>();
        MAP_OF_ALERTS.put("assign","Assign");
        MAP_OF_ALERTS.put("accept","Accept");
        //MAP_OF_ALERTS.put("suspicion validated","Suspicion Validated");
        MAP_OF_ALERTS.put("assign to me","Assign to Me");
        //MAP_OF_ALERTS.put("close","Close");
        MAP_OF_ALERTS.put("close fraud","Close (Fraud)");
        MAP_OF_ALERTS.put("close not fraud","Close (Not Fraud)");
        //MAP_OF_ALERTS.put("close non-suspicious","Close Non-Suspicious");
        //MAP_OF_ALERTS.put("close suspicious","Close Suspicious");
        MAP_OF_ALERTS.put("re-open","Re-Open");
        MAP_OF_ALERTS.put("send to investigation","Send to Investigation");
        MAP_OF_ALERTS.put("link to current case","Link to Current Case");
        MAP_OF_ALERTS.put("link to existing case","Link to Existing Case");
        MAP_OF_ALERTS.put("link to new case","Link to New Case");
        MAP_OF_ALERTS.put("unlink","Unlink");

        MAP_OF_CASES = new HashMap<>();
        MAP_OF_CASES.put("assign","Assign");
        //MAP_OF_CASES.put("close","Close");
        MAP_OF_CASES.put("close fraud","Close (Fraud)");
        //MAP_OF_CASES.put("close","Close (Not Fraud)");
        MAP_OF_CASES.put("close not fraud","Close (Not Fraud)");
        //MAP_OF_CASES.put("suspicion validated","Suspicion Validated");
        //MAP_OF_CASES.put("close non-suspicious","Close Non-Suspicious");
        //MAP_OF_CASES.put("close suspicious","Close Suspicious");
        MAP_OF_CASES.put("link to current case","Link to Current Case");
        MAP_OF_CASES.put("link to existing case group","Link to an Existing Case Group");
        MAP_OF_CASES.put("link to new case group","Link to a New Case Group");
        MAP_OF_CASES.put("re-open","Re-Open");
    }
}

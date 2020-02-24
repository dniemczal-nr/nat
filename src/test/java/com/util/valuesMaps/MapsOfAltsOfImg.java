package com.util.valuesMaps;

import java.util.HashMap;
import java.util.Map;

public class MapsOfAltsOfImg {

    public static final Map<String,String> MAP_OF_IMG_ALTS_MA_ALERTS;
    public static final Map<String,String> MAP_OF_IMG_ALTS_MA_CASES;
    public static final Map<String,String> MAP_OF_IMG_ALTS_MA_SUBJECT_CASE;
    public static final Map<String,String> MAP_OF_IMG_ALTS_QUEUED_ALERTS;
    public static final Map<String,String> MAP_OF_IMG_ALTS_MY_CASES;

    static {
        MAP_OF_IMG_ALTS_MA_ALERTS = new HashMap<>();
        MAP_OF_IMG_ALTS_MA_ALERTS.put("note","Attach new Note to selected alert(s)");
        MAP_OF_IMG_ALTS_MA_ALERTS.put("send notification","Send notification");
        MAP_OF_IMG_ALTS_MA_ALERTS.put("email","Send Email");
        MAP_OF_IMG_ALTS_MA_ALERTS.put("create task","Create New Task");
        MAP_OF_IMG_ALTS_MA_ALERTS.put("link to new case","Link alert(s) to a new case");
        MAP_OF_IMG_ALTS_MA_ALERTS.put("link to current case","Link selected alert(s) to the current case");
        MAP_OF_IMG_ALTS_MA_ALERTS.put("link to existing case","Link alert(s) to an existing case");
        MAP_OF_IMG_ALTS_MA_ALERTS.put("assign","Assign");
        MAP_OF_IMG_ALTS_MA_ALERTS.put("close not investigated","Close Not Investigated");

        MAP_OF_IMG_ALTS_MA_CASES = new HashMap<>();
        MAP_OF_IMG_ALTS_MA_CASES.put("note","Add Note");
        MAP_OF_IMG_ALTS_MA_CASES.put("send notification","Send notification");
        MAP_OF_IMG_ALTS_MA_CASES.put("email","Send Email");
        MAP_OF_IMG_ALTS_MA_CASES.put("create task","Create New Task");
        MAP_OF_IMG_ALTS_MA_CASES.put("link to current case","Link selected cases to current case");
        MAP_OF_IMG_ALTS_MA_CASES.put("create new case group","Create New Case Group on selected Cases");
        MAP_OF_IMG_ALTS_MA_CASES.put("link to existing case group","Link to existing Case Group");
        MAP_OF_IMG_ALTS_MA_CASES.put("assign","Assign");
        MAP_OF_IMG_ALTS_MA_CASES.put("close not investigated","Close Not Investigated");

        MAP_OF_IMG_ALTS_MA_SUBJECT_CASE = new HashMap<>();
        MAP_OF_IMG_ALTS_MA_SUBJECT_CASE.put("note","Attach new note to selected subjects");
        MAP_OF_IMG_ALTS_MA_SUBJECT_CASE.put("create case","Create case on selected subjects");
        MAP_OF_IMG_ALTS_MA_SUBJECT_CASE.put("link subject to current case","Link selected subjects to the "
                + "current case");
        MAP_OF_IMG_ALTS_MA_SUBJECT_CASE.put("link subject to case","Link Subjects to an existing case");
        MAP_OF_IMG_ALTS_MA_SUBJECT_CASE.put("generate correspondence","Generate Correspondence");

        MAP_OF_IMG_ALTS_QUEUED_ALERTS = new HashMap<>();
        MAP_OF_IMG_ALTS_QUEUED_ALERTS.put("export to csv","Export To CSV");

        MAP_OF_IMG_ALTS_MY_CASES = new HashMap<>();
        MAP_OF_IMG_ALTS_MY_CASES.put("export to csv","Export to CSV");
    }

}

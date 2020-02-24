package com.util.valuesMaps;

import java.util.HashMap;
import java.util.Map;

public class MapsOfClassesAuditLog {

    public static final Map<String,String> MAP_OF_CASE_CLASS;
    public static final Map<String,String> MAP_OF_ALERTS_CLASS;
    public static final Map<String, String> MAP_OF_SUBJECT_CLASS;
    public static final Map<String, String> MAP_OF_ALERT_ATTACH_FILE_CLASS;
    public static final Map<String, String> MAP_OF_CASE_ATTACH_FILE_CLASS;
    public static final Map<String,String> ALERT_INVESTIGATIONS_HEADER;

    static {
        MAP_OF_CASE_CLASS = new HashMap<>();
        MAP_OF_CASE_CLASS.put("date","ACTION_DATE");
        MAP_OF_CASE_CLASS.put("action","ACTION_ID");
        MAP_OF_CASE_CLASS.put("comment","COMMENT_TEXT");
        MAP_OF_CASE_CLASS.put("performed by","PERFORMED_BY");
        MAP_OF_CASE_CLASS.put("from status","FROM_STATUS_CODE");
        MAP_OF_CASE_CLASS.put("to status","TO_STATUS_CODE");
        MAP_OF_CASE_CLASS.put("reason","REASON_CODE");
        MAP_OF_CASE_CLASS.put("case id","CASE_IDENTIFIER");

        MAP_OF_ALERTS_CLASS = new HashMap<>();
        MAP_OF_ALERTS_CLASS.put("date","ACTION_DATE");
        MAP_OF_ALERTS_CLASS.put("action","ACTION_ID");
        MAP_OF_ALERTS_CLASS.put("comment","COMMENT_TEXT");
        MAP_OF_ALERTS_CLASS.put("performed by","PERFORMED_BY");
        MAP_OF_ALERTS_CLASS.put("from status","FROM_STATUS_CODE");
        MAP_OF_ALERTS_CLASS.put("to status","TO_STATUS_CODE");
        MAP_OF_ALERTS_CLASS.put("reason","REASON_CODE");

        MAP_OF_SUBJECT_CLASS = new HashMap<>();
        MAP_OF_SUBJECT_CLASS.put("date","cell_EIM_AssocPartyAuditLog_actionDate");
        MAP_OF_SUBJECT_CLASS.put("action","cell_EIM_AssocPartyAuditLog_Action");
        MAP_OF_SUBJECT_CLASS.put("comment","cell_EIM_AssocPartyAuditLog_CommentText");
        MAP_OF_SUBJECT_CLASS.put("performed by","cell_EIM_AssocPartyAuditLog_performedBy");
        MAP_OF_SUBJECT_CLASS.put("reason","cell_EIM_AssocPartyAuditLog_Reason");

        MAP_OF_ALERT_ATTACH_FILE_CLASS = new HashMap<>();
        MAP_OF_ALERT_ATTACH_FILE_CLASS.put("date","cell_EIM_AlertAttachedFile_Date");
        MAP_OF_ALERT_ATTACH_FILE_CLASS.put("document name","cell_EIM_AlertAttachedFile_DocumentName");
        MAP_OF_ALERT_ATTACH_FILE_CLASS.put("performed by","cell_EIM_AlertAttachedFile_AttachedBy");
        MAP_OF_ALERT_ATTACH_FILE_CLASS.put("comment","cell_EIM_AlertAttachedFile_Comment");
        MAP_OF_ALERT_ATTACH_FILE_CLASS.put("file type","cell_EIM_AlertAttachedFile_FileType");

        MAP_OF_CASE_ATTACH_FILE_CLASS = new HashMap<>();
        MAP_OF_CASE_ATTACH_FILE_CLASS.put("date","cell_EIM_CaseAttachedFile_Date");
        MAP_OF_CASE_ATTACH_FILE_CLASS.put("document name","cell_EIM_CaseAttachedFile_DocumentName");
        MAP_OF_CASE_ATTACH_FILE_CLASS.put("performed by","cell_EIM_CaseAttachedFile_AttachedBy");
        MAP_OF_CASE_ATTACH_FILE_CLASS.put("comment","cell_EIM_CaseAttachedFile_Comment");
        MAP_OF_CASE_ATTACH_FILE_CLASS.put("file type","cell_EIM_CaseAttachedFile_FileType");

        ALERT_INVESTIGATIONS_HEADER = new HashMap<>();
        ALERT_INVESTIGATIONS_HEADER.put("date closed","cell_CF_Investigations_DateClosed");
        ALERT_INVESTIGATIONS_HEADER.put("decision","cell_CF_Investigations_Decision");
        ALERT_INVESTIGATIONS_HEADER.put("risk","cell_CF_Investigations_Risk");
        ALERT_INVESTIGATIONS_HEADER.put("fraud type","cell_CF_Investigations_FraudType");
        ALERT_INVESTIGATIONS_HEADER.put("fraud category","cell_CF_Investigations_FraudCategory");
        ALERT_INVESTIGATIONS_HEADER.put("investigators","cell_CF_Investigations_Investigator");
    }

}

package com.util.valuesMaps;

import java.util.HashMap;
import java.util.Map;

public class MapsOfNames {

    public static final Map<String,String> MAP_OF_CASE_NAME_FIELDS_ALL_CASES;
    public static final Map<String,String> MAP_OF_ALERT_NAME_FIELDS_ALL_ALERTS;
    public static final Map<String,String> MAP_OF_CASE_NAME_FIELDS_SELECT_CASES;
    public static final Map<String,String> MAP_OF_CASE_DETAILS_NAME_FIELDS;
    public static final Map<String,String> MAP_OF_NEW_SUBJECT_FIELDS;
    public static final Map<String,String> MAP_OF_SEARCH_SUBJECT_FIELDS;
    public static final Map<String,String> MAP_OF_NEW_MINOR_GROUP_FIELDS;
    public static final Map<String,String> MAP_OF_FRAUD_ALERT_FIELDS;
    public static final Map<String,String> MAP_OF_FRAUD_CASES_FIELDS;
    public static final Map<String,String> MAP_OF_NEW_ALERT_TASK_FIELDS;
    public static final Map<String,String> MAP_OF_NEW_CASE_TASK_FIELDS;
    public static final Map<String,String> MAP_OF_CLOSE_NOT_INVESTIGATED_FIELDS;
    public static final Map<String,String> MAP_OF_SEARCH_ALL_ALERTS_FIELDS;
    public static final Map<String,String> MAP_OF_CASE_GROUP_NAME_FIELDS_SELECT_CASES;

    static {
        
        MAP_OF_CASE_DETAILS_NAME_FIELDS = new HashMap<>();
        MAP_OF_CASE_DETAILS_NAME_FIELDS.put("name", "CASE_NAME");
        MAP_OF_CASE_DETAILS_NAME_FIELDS.put("description", "CASE_DESCRIPTION");
        MAP_OF_CASE_DETAILS_NAME_FIELDS.put("alternate identifier", "ALTERNATE_CASE_ID");
        MAP_OF_CASE_DETAILS_NAME_FIELDS.put("due date", "DUE_DATE");

        MAP_OF_CASE_GROUP_NAME_FIELDS_SELECT_CASES = new HashMap<>();
        MAP_OF_CASE_GROUP_NAME_FIELDS_SELECT_CASES.put("date from","CREATION_TIMESTAMP_FROM");
        MAP_OF_CASE_GROUP_NAME_FIELDS_SELECT_CASES.put("created between from","CREATION_TIMESTAMP_FROM");

        MAP_OF_ALERT_NAME_FIELDS_ALL_ALERTS = new HashMap<>();
        MAP_OF_ALERT_NAME_FIELDS_ALL_ALERTS.put("alert id","ALERT_IDENTIFIER");
        MAP_OF_ALERT_NAME_FIELDS_ALL_ALERTS.put("date from","CREATION_TIMESTAMP_FROM");
        MAP_OF_ALERT_NAME_FIELDS_ALL_ALERTS.put("active/inactive","ACTIVE_FLAG");
        MAP_OF_ALERT_NAME_FIELDS_ALL_ALERTS.put("type/sub-type","DOMAIN_ID");
        MAP_OF_ALERT_NAME_FIELDS_ALL_ALERTS.put("status","STATUS_RESOURCE_KEY");

        MAP_OF_CASE_NAME_FIELDS_ALL_CASES = new HashMap<>();
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("case id","CASE_IDENTIFIER");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("case name","CASE_NAME");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("created between from","CREATION_TIMESTAMP_FROM");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("date from","CREATION_TIMESTAMP_FROM");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("created between to","CREATION_TIMESTAMP_TO");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("alternate identifier","ALTERNATE_CASE_ID");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("assigned to","allCases.ASSIGNED_TO");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("description","DESCRIPTION");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("active/inactive","allCases.ACTIVE_FLAG");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("status","STATUS_RESOURCE_KEY");
        MAP_OF_CASE_NAME_FIELDS_ALL_CASES.put("status select","STATUS_ID");

        MAP_OF_NEW_SUBJECT_FIELDS = new HashMap<>();
        MAP_OF_NEW_SUBJECT_FIELDS.put("title","PERSON_TITLE");
        MAP_OF_NEW_SUBJECT_FIELDS.put("first name","FIRSTNAME");
        MAP_OF_NEW_SUBJECT_FIELDS.put("middle name","MIDDLENAME");
        MAP_OF_NEW_SUBJECT_FIELDS.put("last name","LASTNAME");
        MAP_OF_NEW_SUBJECT_FIELDS.put("suffix","SUFFIX");
        MAP_OF_NEW_SUBJECT_FIELDS.put("profession","OCCUPATION");
        MAP_OF_NEW_SUBJECT_FIELDS.put("date of birth","DATE_OF_BIRTH");
        MAP_OF_NEW_SUBJECT_FIELDS.put("name","COMPANYNAME");
        MAP_OF_NEW_SUBJECT_FIELDS.put("tax number","TAX_NUMBER");
        MAP_OF_NEW_SUBJECT_FIELDS.put("primary activity","PRIMARYACTIVITY");
        MAP_OF_NEW_SUBJECT_FIELDS.put("date of incorporation","DATEOFINCORPORATION");
        MAP_OF_NEW_SUBJECT_FIELDS.put("registration number","REGISTRATIONNUMBER");
        MAP_OF_NEW_SUBJECT_FIELDS.put("secondary activity","SECONDARYACTIVITY");
        MAP_OF_NEW_SUBJECT_FIELDS.put("vat number","VAT");

        MAP_OF_SEARCH_SUBJECT_FIELDS = new HashMap<>();
        MAP_OF_SEARCH_SUBJECT_FIELDS.put("subject name","ASSOCIATED_PARTY_NAME");
        MAP_OF_SEARCH_SUBJECT_FIELDS.put("tax number","TAX_NUMBER");
        MAP_OF_SEARCH_SUBJECT_FIELDS.put("occupation","OCCUPATION");
        MAP_OF_SEARCH_SUBJECT_FIELDS.put("primary activity","PRIMARY_ACTIVITY");
        MAP_OF_SEARCH_SUBJECT_FIELDS.put("subject type","PARTY_TYPE_CODE");
        MAP_OF_SEARCH_SUBJECT_FIELDS.put("category","PARTY_CATEGORY_CODE");
        MAP_OF_SEARCH_SUBJECT_FIELDS.put("source","SOURCE_SYSTEM");


        MAP_OF_NEW_MINOR_GROUP_FIELDS = new HashMap<>();
        MAP_OF_NEW_MINOR_GROUP_FIELDS.put("name","NAME");
        MAP_OF_NEW_MINOR_GROUP_FIELDS.put("description","DESCRIPTION");
        MAP_OF_NEW_MINOR_GROUP_FIELDS.put("type/sub-type","DOMAIN_ID");
        MAP_OF_NEW_MINOR_GROUP_FIELDS.put("risk","RISK");
        MAP_OF_NEW_MINOR_GROUP_FIELDS.put("reason","REASON");
        MAP_OF_NEW_MINOR_GROUP_FIELDS.put("organization unit","ORGUNIT");
        MAP_OF_NEW_MINOR_GROUP_FIELDS.put("due date","DUEDATE");

        MAP_OF_FRAUD_ALERT_FIELDS = new HashMap<>();
        MAP_OF_FRAUD_ALERT_FIELDS.put("reason","REASON_CODE");
        MAP_OF_FRAUD_ALERT_FIELDS.put("comment","COMMENT");
        MAP_OF_FRAUD_ALERT_FIELDS.put("category","DOM_REP_REASON_CODE_PARENT");
        MAP_OF_FRAUD_ALERT_FIELDS.put("subcategory","DOM_REP_REASON_CODE");
        MAP_OF_FRAUD_ALERT_FIELDS.put("risk","RISK");

        MAP_OF_FRAUD_CASES_FIELDS = new HashMap<>();
        MAP_OF_FRAUD_CASES_FIELDS.put("reason","REASON_CODE");
        MAP_OF_FRAUD_CASES_FIELDS.put("comment","COMMENT");
        MAP_OF_FRAUD_CASES_FIELDS.put("category","DOM_REP_REASON_CODE_PARENT");
        MAP_OF_FRAUD_CASES_FIELDS.put("subcategory","DOM_REP_REASON_CODE");

        MAP_OF_NEW_ALERT_TASK_FIELDS = new HashMap<>();
        MAP_OF_NEW_ALERT_TASK_FIELDS.put("description","DESCRIPTION");
        MAP_OF_NEW_ALERT_TASK_FIELDS.put("due date time","DUE_DATE");

        MAP_OF_NEW_CASE_TASK_FIELDS = new HashMap<>();
        MAP_OF_NEW_CASE_TASK_FIELDS.put("description","DESCRIPTION");
        MAP_OF_NEW_CASE_TASK_FIELDS.put("due date time","DUEDATE");

        MAP_OF_CLOSE_NOT_INVESTIGATED_FIELDS = new HashMap<>();
        MAP_OF_CLOSE_NOT_INVESTIGATED_FIELDS.put("comment","COMMENT");
        MAP_OF_CLOSE_NOT_INVESTIGATED_FIELDS.put("reason","REASON_CODE");

        MAP_OF_CASE_NAME_FIELDS_SELECT_CASES = new HashMap<>();
        MAP_OF_CASE_NAME_FIELDS_SELECT_CASES.put("case id","CASE_IDENTIFIER");
        MAP_OF_CASE_NAME_FIELDS_SELECT_CASES.put("case name","CASE_NAME");
        MAP_OF_CASE_NAME_FIELDS_SELECT_CASES.put("created between from","CREATION_TIMESTAMP_FROM");
        MAP_OF_CASE_NAME_FIELDS_SELECT_CASES.put("date from","CREATION_TIMESTAMP_FROM");
        MAP_OF_CASE_NAME_FIELDS_SELECT_CASES.put("status","STATUS_ID");
        MAP_OF_CASE_NAME_FIELDS_SELECT_CASES.put("status select","STATUS_ID");

        MAP_OF_SEARCH_ALL_ALERTS_FIELDS = new HashMap<>();
        MAP_OF_SEARCH_ALL_ALERTS_FIELDS.put("alert id","ALERT_IDENTIFIER");
        MAP_OF_SEARCH_ALL_ALERTS_FIELDS.put("date from","CREATION_TIMESTAMP_FROM");
        MAP_OF_SEARCH_ALL_ALERTS_FIELDS.put("active/inactive","ACTIVE_FLAG");
        MAP_OF_SEARCH_ALL_ALERTS_FIELDS.put("status","STATUS_RESOURCE_KEY");
        MAP_OF_SEARCH_ALL_ALERTS_FIELDS.put("status select","STATUS_ID");
    }
    

}

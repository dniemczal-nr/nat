package com.util;

import com.netreveal.pages.other.auditPages.*;
import com.netreveal.pages.other.interfaces.IAuditLogTable;

public class StepDefsHelper {

    private String badTypeAlertOrCase = "Wrong value been passed please chose: alert, case or subject";
    private IAuditLogTable commonPage;

    public String returnCorrectDateFromCommentAuditLog(String objectType) {
        if (objectType != null) {
            commonPage = returnCorrectALObject(objectType);
            if (commonPage != null) {
                return commonPage.substringDateFromDateField();
            }
        }
        return badTypeAlertOrCase;
    }

    public String returnCorrectCommentAuditLog(String objectType, String columnName) {
        if (objectType != null) {
            commonPage = returnCorrectALObject(objectType);
            if (commonPage != null) {
                if (columnName.equals("to status") || columnName.equals("from status") || columnName.equals("action")) {
                    String fixedResult = commonPage
                            .takeValueFromAuditLogTable(columnName).replaceAll("/[^0-9a-zA-Z]+/g","");
                    return fixedResult;
                }
                return commonPage.takeValueFromAuditLogTable(columnName);
            }
        }
        return badTypeAlertOrCase;
    }

    public String returnStringFromALAttachFile(String columnName, String objectType) {
        if (objectType != null) {
            if (objectType.toLowerCase().equals("alert")) {
                commonPage = ALAlertAttachFilePage.initAuditLogAttachFilePage();
                return commonPage.takeValueFromAuditLogTable(columnName);
            } else if (objectType.toLowerCase().equals("case")) {
                commonPage = ALCaseAttachFilePage.initALCaseAttachFilePage();
                return commonPage.takeValueFromAuditLogTable(columnName);
            }
        }
        return badTypeAlertOrCase;
    }

    public String returnDateFromALAttachFile(String objectType) {
        if (objectType != null) {
            if (objectType.toLowerCase().equals("alert")) {
                commonPage = ALAlertAttachFilePage.initAuditLogAttachFilePage();
                return commonPage.substringDateFromDateField();
            } else if (objectType.toLowerCase().equals("case")) {
                commonPage = ALCaseAttachFilePage.initALCaseAttachFilePage();
                return commonPage.substringDateFromDateField();
            }
        }
        return badTypeAlertOrCase;
    }

    //option for future development to change into map named stepDefsMaps/auditLogMap
    //or to change the name of init method for of the child classes
    private IAuditLogTable returnCorrectALObject(String auditLogName) {
        switch (auditLogName.toLowerCase()) {
            case "alert":
                return AuditLogPage.initAuditLogPage();
            case "case":
                return AuditLogCasePage.initAuditLogCasePage();
            case "subject":
                return AuditLogSubjectPage.initAuditLogSubjectPage();
            default:
                return null;
        }
    }

}

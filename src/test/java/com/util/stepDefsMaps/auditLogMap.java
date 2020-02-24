package com.util.stepDefsMaps;

public class auditLogMap {

    //option for future development to change stepDefsHelper switch
    // not sure abut this ide could be low on performance considering static field
    //I think it would be far more better to change the names of initMethod for each to the same
    //use the interface advantage then to replace the switch in stepDefHelper
    //public static final Map<String, IAuditLogTable> AUDIT_LOG_MAPS;

    static {

        //AUDIT_LOG_MAPS = new HashMap<>();
        //AUDIT_LOG_MAPS.put("alert", AuditLogPage.initAuditLogPage());
        //AUDIT_LOG_MAPS.put("case", AuditLogCasePage.initAuditLogCasePage());
        //AUDIT_LOG_MAPS.put("subject", AuditLogSubjectPage.initAuditLogSubjectPage());

    }

}

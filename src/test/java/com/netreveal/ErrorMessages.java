package com.netreveal;

public class ErrorMessages {

    public static final String NOTIFICATION_MANDATORY = "CFG-10059 - There were validation errors, see below.\n"
            + "CFG-10021 - Notification is mandatory.";

    public static final String EMPTY_TASK_WARNING = "CFG-10059 - There were validation errors, see below.\n"
            + "CFG-10021 - Due Date Time is mandatory.\n"
            + "CFG-10021 - Description is mandatory.";

    public static final String EMPTY_NOTES_WARNING = "CFG-10059 - There were validation errors, see below.\n"
            + "CFG-10021 - Note is mandatory.";

    public static final String NO_ALERT_RECORD = "No records found";

    public static final String domainMismatchWarningPaymentScreening = "WRN_PS008 - Please select alerts with the same characteristics i.e. same domain, same organisation unit";

    public static final String domainMismatchWarningEntityScreening = "WRN_ES100 - Please select alerts with the same characteristics i.e. same domain, same organisation unit";

    public static final String orgUnitMismatchWarningLmScreening = "CFG-42002 - Could not process the workflow action 'VISA_PF_VPL_LM_InProcess_Mass' due to lack of permissions.";
}

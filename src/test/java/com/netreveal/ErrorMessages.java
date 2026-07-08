package com.netreveal;

import java.util.Map;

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


    public static final String TE_EXCEEDS_MAX_LENGTH =
            "R-01: Party with name 'Hans Mueller' is missing address country. Unable to Process PDF. | "
                    + "Party with name 'Anna Garcia' is missing address country. Unable to Process PDF. | "
                    + "Party with name 'TEST STAR HOLDINGS LTD' is missing address country. Unable to Process PDF. | "
                    + "R-04: Missing title/Invalid title 'Other' is selected for Board of directors (Noah Carter). Unable to Process PDF. | "
                    + "Missing title/Invalid title 'Other' is selected for Board of directors (Emma Lopez). Unable to Process PDF. | "
                    + "R-06: Question q8a_last_examination_date date format is invalid. Unable to Process PDF.";


    public static final String MISSING_ADDRESS_COUNTRY =
            "R-01: Party with name 'Patricia Bennett' is missing address country. Unable to Process PDF.";



    private static final Map<String, String> FILE_TO_ERROR = Map.of(
            "Exceed_Max_Length.pdf", TE_EXCEEDS_MAX_LENGTH,
            "Additional_Validation_Errors.pdf",MISSING_ADDRESS_COUNTRY

    );

    public static String getExpectedErrorByFileName(String fileName) {
        String message = FILE_TO_ERROR.get(fileName);
        if (message == null) {
            throw new IllegalArgumentException("No expected error configured for file: " + fileName);
        }
        return message;
    }

}

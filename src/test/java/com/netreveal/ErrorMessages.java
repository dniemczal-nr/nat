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


    public static final String MULTIPLE_ERRORS =
            "R-01: Party with name 'Hans Mueller' is missing address country. Unable to Process PDF. | "
                    + "Party with name 'Anna Garcia' is missing address country. Unable to Process PDF. | "
                    + "Party with name 'TEST STAR HOLDINGS LTD' is missing address country. Unable to Process PDF. | "
                    + "R-04: Missing title/Invalid title 'Other' is selected for Board of directors (Noah Carter). Unable to Process PDF. | "
                    + "Missing title/Invalid title 'Other' is selected for Board of directors (Emma Lopez). Unable to Process PDF. | "
                    + "R-06: Question q8a_last_examination_date date format is invalid. Unable to Process PDF.";


    public static final String MISSING_ADDRESS_COUNTRY =
            "R-01: Party with name 'Patricia Bennett' is missing address country. Unable to Process PDF.";

    public static final String INVALID_DATE_FORMAT =
            "R-01: Party with name 'Patricia Bennett' is missing address country. Unable to Process PDF. | "
                    + "R-06: Question certification.date date format is invalid. Unable to Process PDF.";

    public static final String EXCEEDS_MAX_LENGTH =
            "R-01: Party with name 'Patricia Bennett' is missing address country. Unable to Process PDF.";

    public static final String DUPLICATE_CHILD_NAME =
            "R-01: Party with name 'Test SR Score Date' is missing address country. Unable to Process PDF. | "
                    + "R-02: Duplicate party names exist within same Parent Entity/Sub Entity. Unable to Process PDF.";

    public static final String MISSING_PARENT_ENTITY =
            "R-01: Party with name 'Patricia Bennett' is missing address country. Unable to Process PDF. | "
                    + "R-03: Missing Parent Entity details for Beneficial Owners/Sub Entities. Unable to Process PDF.";

    public static final String INVALID_DIRECTOR_TITLE =
            "R-01: Party with name 'Patricia Bennett' is missing address country. Unable to Process PDF. | "
                    + "R-04: Missing title/Invalid title 'Other' is selected for Board of directors (Erik Johansen). Unable to Process PDF. | "
                    + "Missing title/Invalid title 'Other' is selected for Board of directors (Ingrid Berg). Unable to Process PDF.";

    private static final Map<String, String> FILE_TO_ERROR = Map.of(
            "Multiple_Errors.pdf", MULTIPLE_ERRORS,
            "Missing_Address_Country.pdf", MISSING_ADDRESS_COUNTRY,
            "Invalid_Date_Format.pdf", INVALID_DATE_FORMAT,
            "Exceed_Max_Length.pdf", EXCEEDS_MAX_LENGTH,
            "Duplicate_Child_Name.pdf", DUPLICATE_CHILD_NAME,
            "Missing_Parent_Entity.pdf", MISSING_PARENT_ENTITY,
            "Invalid_Director_Title.pdf", INVALID_DIRECTOR_TITLE
    );

    public static String getExpectedErrorByFileName(String fileName) {
        String message = FILE_TO_ERROR.get(fileName);
        if (message == null) {
            throw new IllegalArgumentException("No expected error configured for file: " + fileName);
        }
        return message;
    }

}

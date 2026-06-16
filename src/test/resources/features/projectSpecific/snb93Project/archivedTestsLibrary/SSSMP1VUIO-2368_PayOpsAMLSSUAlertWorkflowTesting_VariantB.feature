####################################################################################################
# SSSMP1VUIO-2368 - VARIANT B (session consolidation, but every step path is 1-1 with the original)
#
# RULES OF THIS REWRITE:
#   - No screen/path substitutions. Each behaviour uses EXACTLY the same steps/screens as the
#     original feature (e.g. No Response / Information Received use "Group Work->Query Team Alert
#     Search"; Reject/Release/Information/Escalation/Mass Assign use "Group Work->All Alerts").
#   - All original assertions are preserved (including "Key Action ... is not present" and the
#     "I see following values in dropdown field" steps).
#   - The ONLY change vs original is session grouping: per Examples row we minimise logins by
#     batching the admin setup into one admin session and all user checks into one user session.
#
# COVERAGE MAP (1-1 with original):
#   Outline 1: No Response + Information Received (Query Team path) - PayOps & AML.
#   Outline 2: PayOps Under-Investigation/No-Response actions (Reject/Release/Information/
#              Escalation, both start states) + positive Mass Assign.
#   Outline 3: AML/SSU negative permission checks (New / Under Investigation / No Response) +
#              negative Mass Assign.
#
# DATA NOTE: the data setup scenarios send MULTIPLE_*_TESTDATA. Outline 2's user session consumes
#   several "New" alerts per DataSource - ensure the pool is large enough.
####################################################################################################

@SSSMP1VUIO-2368_VARIANT_B

Feature: SSSMP1VUIO-2368-PayOpsAMLSSU Alert Workflow permissions (Variant B - session per DataSource, 1-1 paths)

    Background:
        Given I open NetReveal Environment

    ################################################################################################
    # DATA PREPARATION (identical to the original)
    ################################################################################################
    Scenario: Sending an MX message using MQ, and checking the WLM response for test data purposes
        When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-739_Pain001.xml"
        And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_SSU_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_PAYOPS_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"

    Scenario: Sending an MT message using SOAP, and checking the WLM response
        When I send messages via SOAP API from files 15 times and return with "HIT"
            | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml |

    ################################################################################################
    # OUTLINE 1: No Response + Information Received from Information Requested (Query Team path, 1-1)
    #   Admin (Query Team Alert Search) prepares 2 alerts -> Information Requested,
    #   then the user (Query Team Alert Search) performs No Response and Information Received.
    ################################################################################################
    Scenario Outline: Non-compliance Alert - No Response and Information Received from Information Requested
   # ==================== ADMIN SESSION ====================
        When I log into NetReveal as "admin"
   # --- Prep #1: alert -> Information Requested (consumed by the user's No Response) ---
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field           | value      |
            | Date From       | 01/05/2009 |
            | Active/Inactive | Active     |
            | Status          | New        |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
        And I select the first Wlm Alert on the Query Alerts Search Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
   # --- Prep #2: alert -> Information Requested (consumed by the user's Information Received) ---
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field           | value      |
            | Date From       | 01/05/2009 |
            | Active/Inactive | Active     |
            | Status          | New        |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
        And I select the first Wlm Alert on the Query Alerts Search Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        Then I am logging out

   # ==================== USER SESSION ====================
   # No Response from Information Requested (1-1 with the original)
        And I log into NetReveal as "payment_operations_aml_ssu_query_user"
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field           | value                 |
            | Date From       | 01/05/2009            |
            | Active/Inactive | Active                |
            | Status          | Information Requested |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
        And I select the first Wlm Alert on the Query Alerts Search Page
        And I wait for end of the processing
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
   # Information Received from Information Requested (1-1 with the original)
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field           | value                 |
            | Date From       | 01/05/2009            |
            | Active/Inactive | Active                |
            | Status          | Information Requested |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
        And I select the first Wlm Alert on the Query Alerts Search Page
        And I wait for end of the processing
        And I select key action type: "Information Received"
        And I search and select for "%_%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Workflow completion success message is visible on Confirmation page
        And I assert that Alert status is "Under Investigation"
        Then I am logging out

        Examples:
            | DataSource | TypeSubType        | GroupName                             |
            | SarieMX    | Payment Operations | Payment Operations Investigator Group |
            | SWIFT      | Payment Operations | Payment Operations Investigator Group |
            | SARIE      | Payment Operations | Payment Operations Investigator Group |
            | MoneyGram  | Payment Operations | Payment Operations Investigator Group |
            | SarieMX    | AML                | AML Investigator Group                |
            | SWIFT      | AML                | AML Investigator Group                |
            | SARIE      | AML                | AML Investigator Group                |
            | MoneyGram  | AML                | AML Investigator Group                |

    ################################################################################################
    # OUTLINE 2: PayOps - Reject/Release/Information/Escalation (Under Investigation AND No Response)
    #            + positive Mass Assign. Everything is done by the user exactly as in the original
    #            (the user performs the Assign himself), in a single user session.
    #            Admin only pre-assigns the Mass Assign alert (as in the original Mass Assign).
    ################################################################################################
    Scenario Outline: Verify if PayOpsAMLSSU can perform all positive PayOps actions
   # ==================== ADMIN SESSION (Mass Assign prep only, 1-1 with original Mass Assign) ===========
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I filter results by "Realtime Message ID" column with "<RtMessage>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "Payment Operations, AML, SSU Query Team Group" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I logout

   # ==================== USER SESSION ====================
        When I log into NetReveal as "<users>"
   #Request Reject from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Reject"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Reject Requested"
        And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
        And I assert that Key Action "Reject" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Reject from No Response
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Reject"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Reject Requested"
        And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
        And I assert that Key Action "Reject" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Release from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%<Domain>%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Release Requested"
        And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
        And I assert that Key Action "Release" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Release from No Response
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Release"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Release Requested"
        And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
        And I assert that Key Action "Release" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Information from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
   #No Response from Information Requested
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
   #Request Information from No Response
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
   #Request Escalation from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Escalation Requested"
        And I assert that Key Action "Escalate to Compliance" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Escalation from No Response
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Escalation"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Escalation Requested"
        And I assert that Key Action "Escalate to Compliance" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Mass Assign (positive) - on the alert pre-assigned by the admin (filtered by Realtime Message ID)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I filter results by "Realtime Message ID" column with "<RtMessage>" value
        And I select first checkbox on Alert Details Page
        And I click button with label: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I am logging out

        Examples:
            | alerts | users                                 | GroupName                             | Domain             | DataSource | RtMessage                   |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SarieMX    | SSSMP1VUIO#SARIEMX#PayOps   |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SWIFT      | SSSMP1VUIO#SWIFTMT#PAYOPS   |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SARIE      | SSSMP1VUIO#SWIFTMT#PAYOPS   |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | MoneyGram  | SSSMP1VUIO#MONEYGRAM#PAYOPS |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | QuickPay   | SSSMP1VUIO#QUICKPAY         |

    ################################################################################################
    # OUTLINE 3: AML/SSU negative permission checks (1-1 with the original negative scenarios)
    #   Admin prepares one alert -> Under Investigation (reused for UI-status negatives + Mass Assign)
    #   and one alert -> No Response (reused for No-Response-status negatives). Then the user runs
    #   every negative check in a single session.
    ################################################################################################
    Scenario Outline: Verify if PayOpsAMLSSU can't perform forbidden actions on AML or SSU Alerts
   # ==================== ADMIN SESSION (prepare Under Investigation + No Response alerts) ===========
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
   # Prep: alert -> Under Investigation (reused for the Under Investigation negative checks + Mass Assign)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
   # Prep: alert -> No Response (reused for the No Response negative checks)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out

   # ==================== USER SESSION ====================
        And I log into NetReveal as "<users>"
   #Negative: can't Assign (status New)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Request Escalation (status Under Investigation)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Request Information (status Under Investigation)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Information"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Request Reject (status Under Investigation)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Reject"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Request Release (status Under Investigation)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Mass Assign (status Under Investigation)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select first checkbox on Alert Details Page
        And I click button with label: "Assign"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Request Escalation (status No Response)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | <alerts>    |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Request Information (status No Response)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | <alerts>    |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Information"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Request Reject (status No Response)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | <alerts>    |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Reject"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
   #Negative: can't Request Release (status No Response)
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | <alerts>    |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource | GroupName              |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    | AML Investigator Group |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      | SSU Investigator Group |


#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@EmailWizard -Dheadless=false

# =====================================================================================
# CONSOLIDATED Email Wizard coverage for Request Information actions.
# Merged from (originals kept for archival, disabled from @snb_apps_93_005):
#   - SSSMP1VUIO-32  : body length (<=2000) + mandatory recipient validation
#   - SSSMP1VUIO-489 : email actually sent for Information Requested (PO + Compliance),
#                      incl. Request Information after No Response
#   - SSSMP1VUIO-1030: email body NOT auto-populated for SSU alerts
#   - SSSMP1VUIO-990 : SEND_EMAIL_FLAG optional (Yes -> email, No -> no email) for
#                      Under Investigation, No Response and Compliance Confirmation
# =====================================================================================

@snb_apps_93
@EmailWizard
@ConsolidatedSanity
@snb_apps_93_005
@DomainSanity
Feature: Email Wizard for Request Information actions (consolidated)

    Background:
        Given I open NetReveal Environment

    @SSSMP1VUIO-32
    Scenario Outline: SSSMP1VUIO-32 - Email body cannot exceed 2000 chars and cannot be sent without recipient
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value              |
            | Date From       | 01/05/2009         |
            | Active/Inactive | Active             |
            | Status          | New                |
            | Type/Sub-Type   | Payment Operations |
        Then I select the first not locked Wlm Alert on the All Alerts Page
    #MAKING ASSIGN ACTION ON ALERT
        And I select key action type: "<Action>"
        And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
    #MAKING REQUEST INFORMATION ACTION ON ALERT
        And I select key action type: "<Action1>"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
        And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Error message "CFG-10021 - To is mandatory" is visible on Alert Details Page
        And I enter value: "test@netreveal.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter test file: "testFiles/templates/test2001.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Error message "CFG-10027 - Body exceeds maximum length of 2,000" is visible on Alert Details Page
        And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see the element in email preview "From: System UserTo:"
        Then I am logging out

        Examples:
            | users | Action | Action1             |
            | admin | Assign | Request Information |

    @SSSMP1VUIO-489
    Scenario Outline: SSSMP1VUIO-489 - Email message is sent for Alert with Information Requested status
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field                    | value         |
            | Date From                | 01/05/2009    |
            | Alert ID                 | %W%           |
            | Active/Inactive          | Active        |
            | Status                   | New           |
            | Type/Sub-Type            | <TypeSubType> |
            | Unique Message Reference | <RT>          |
        Then I select the first not locked Wlm Alert on the All Alerts Page
    #MAKING ASSIGN ACTION ON ALERT
        And I select key action type: "<Action>"
        And I search and select for "%_%" user in "<Group>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
    #MAKING REQUEST INFORMATION ACTION ON ALERT
        And I select key action type: "<Action1>"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Workflow completion success message is visible on Alert Details Page
        When I go to the the Audit Log on Alert Details Page
    #Check audit log
        Then I assert that following action: "<Action1>" is present on Alert Audit Log page
        Then I assert that following reason: "<Reason1>" is present on Alert Audit Log page
        Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
        Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
        And I assert that following domain: "<Domain1>" is present on Alert Audit Log page
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see the element in email preview "From: System UserTo:"
        Then I am logging out

        Examples:
            | users | Action | Action1             | Reason1                          | AuditFromStatus1    | AuditToStatus1        | Domain1            | TypeSubType        | RT                      | Group                                 |
            | admin | Assign | Request Information | Transaction Information Required | Under Investigation | Information Requested | Payment Operations | Payment Operations | BEAST_REST_TEST_26%      | Payment Operations Investigator Group |
            | admin | Assign | Request Information | Transaction Information Required | Under Investigation | Information Requested | Compliance         | Compliance         | BEAST_REST_TEST_OFAC006% | Compliance Investigator Group         |

    @SSSMP1VUIO-489
    Scenario Outline: SSSMP1VUIO-489 - Request Information after No Response Action is taken
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field                    | value                 |
            | Date From                | 01/05/2009            |
            | Active/Inactive          | Active                |
            | Status                   | Information Requested |
            | Type/Sub-Type            | <TypeSubType>         |
            | Unique Message Reference | <RT>                  |
        Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute No Response action
        And I select key action type: "<Action>"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<Group>" group on the Search EIM User Page
        And I assert that Alert status is "No Response"
        And I navigate to "Audit Log" tab on TF Alert Details Page
    #Check audit log
        Then I assert that following action: "No Response" is present on Alert Audit Log page
        And I assert that following reason: "No Information Provided" is present on Alert Audit Log page
    #MAKING REQUEST INFORMATION ACTION ON ALERT
        And I select key action type: "<Action1>"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Workflow completion success message is visible on Alert Details Page
        When I go to the the Audit Log on Alert Details Page
        Then I assert that following action: "<Action1>" is present on Alert Audit Log page
        Then I assert that following reason: "<Reason1>" is present on Alert Audit Log page
        Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
        Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
        And I assert that following domain: "<Domain1>" is present on Alert Audit Log page
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see the element in email preview "From: System UserTo:"
        Then I am logging out

        Examples:
            | users | Action      | Action1             | Reason1                          | AuditFromStatus1 | AuditToStatus1        | Domain1            | RT                      | Group                                 | TypeSubType        |
            | admin | No Response | Request Information | Transaction Information Required | No Response      | Information Requested | Payment Operations | BEAST_REST_TEST_26%      | Payment Operations Investigator Group | Payment Operations |
            | admin | No Response | Request Information | Transaction Information Required | No Response      | Information Requested | Compliance         | BEAST_REST_TEST_OFAC006% | Compliance Investigator Group         | Compliance         |

    @SSSMP1VUIO-1030
    Scenario Outline: SSSMP1VUIO-1030 - Email body is not auto-populated for SSU alerts (Under Investigation)
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value      |
            | Date From       | 01/05/2009 |
            | Alert ID        | %W%        |
            | Active/Inactive | Active     |
            | Status          | New        |
            | Type/Sub-Type   | SSU        |
        Then I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    # Verify that the email body is not auto-populated
        And I assert that I can see any element with the following field names and values
            | field        | value |
            | MESSAGE_BODY |       |
        Then I am logging out

        Examples:
            | users |
            | admin |

    @SSSMP1VUIO-1030
    Scenario Outline: SSSMP1VUIO-1030 - Email body is not auto-populated for SSU alerts (No Response path)
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value      |
            | Date From       | 01/11/2024 |
            | Alert ID        | %W%        |
            | Active/Inactive | Active     |
            | Status          | New        |
            | Type/Sub-Type   | SSU        |
        Then I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE                  | DROPDOWN FIELD NAME |
            | SSU Investigator Group | GROUP_ID            |
        And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen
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
    #Execute No Response action
        And I click button with label: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    # Verify that the email body is not auto-populated
        And I assert that I can see any element with the following field names and values
            | field        | value |
            | MESSAGE_BODY |       |
        Then I am logging out

        Examples:
            | users |
            | admin |

    @SSSMP1VUIO-990
    Scenario: SSSMP1VUIO-990 - Request Information from Under Investigation (email optional Yes/No)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value              |
            | Date From       | 01/05/2009         |
            | Alert ID        | %W%                |
            | Active/Inactive | Active             |
            | Status          | New                |
            | Type/Sub-Type   | Payment Operations |
        And I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I see following values in dropdown field
            | VALUE | DROPDOWN FIELD NAME |
            | Yes   | SEND_EMAIL_FLAG     |
            | No    | SEND_EMAIL_FLAG     |
        And I select value: "Yes" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
        And I assert that Alert is assigned to user "System User" on Alert Details Page
    # Check audit log
        When I navigate to "Audit Log" tab on TF Alert Details Page
        Then I assert that following action: "Request Information" is present on Alert Audit Log page
        Then I assert that following from status: "Under Investigation" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    # Email check
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see the element in email preview "From: System UserTo:"
    # Under Investigation - No Email sent
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value              |
            | Date From       | 01/05/2009         |
            | Alert ID        | %W%                |
            | Active/Inactive | Active             |
            | Status          | New                |
            | Type/Sub-Type   | Payment Operations |
        And I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I see following values in dropdown field
            | VALUE | DROPDOWN FIELD NAME |
            | Yes   | SEND_EMAIL_FLAG     |
            | No    | SEND_EMAIL_FLAG     |
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
        And I assert that Alert is assigned to user "System User" on Alert Details Page
    # Check audit log
        When I navigate to "Audit Log" tab on TF Alert Details Page
        Then I assert that following action: "Request Information" is present on Alert Audit Log page
        Then I assert that following from status: "Under Investigation" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    # Email check
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see any element with text "no rows found"
        Then I am logging out

    @SSSMP1VUIO-990
    Scenario: SSSMP1VUIO-990 - Request Information from No Response (email optional Yes/No)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value              |
            | Date From       | 01/05/2009         |
            | Alert ID        | %W%                |
            | Active/Inactive | Active             |
            | Status          | New                |
            | Type/Sub-Type   | Payment Operations |
        And I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        Then I assert that Alert status is "Information Requested"
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Alert status is "No Response"
        And I select key action type: "Request Information"
        And I see following values in dropdown field
            | VALUE | DROPDOWN FIELD NAME |
            | Yes   | SEND_EMAIL_FLAG     |
            | No    | SEND_EMAIL_FLAG     |
        And I select value: "Yes" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
        And I assert that Alert is assigned to user "System User" on Alert Details Page
    # Check audit log
        When I navigate to "Audit Log" tab on TF Alert Details Page
        Then I assert that following action: "Request Information" is present on Alert Audit Log page
        Then I assert that following from status: "No Response" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    # Email check
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see the element in email preview "From: System UserTo:"
    # No Response - No Email sent
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value              |
            | Date From       | 01/05/2009         |
            | Alert ID        | %W%                |
            | Active/Inactive | Active             |
            | Status          | New                |
            | Type/Sub-Type   | Payment Operations |
        And I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        Then I assert that Alert status is "Information Requested"
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Alert status is "No Response"
        And I select key action type: "Request Information"
        And I see following values in dropdown field
            | VALUE | DROPDOWN FIELD NAME |
            | Yes   | SEND_EMAIL_FLAG     |
            | No    | SEND_EMAIL_FLAG     |
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
        And I assert that Alert is assigned to user "System User" on Alert Details Page
    # Check audit log
        When I navigate to "Audit Log" tab on TF Alert Details Page
        Then I assert that following action: "Request Information" is present on Alert Audit Log page
        Then I assert that following from status: "No Response" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    # Email check
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see any element with text "no rows found"
        Then I am logging out

    @SSSMP1VUIO-990
    Scenario: SSSMP1VUIO-990 - Compliance Request Information from Compliance Confirmation (email optional Yes/No)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
    # Compliance Confirmation - Email sent
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value              |
            | Date From       | 01/05/2009         |
            | Alert ID        | %W%                |
            | Active/Inactive | Active             |
            | Status          | New                |
            | Type/Sub-Type   | Payment Operations |
        And I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
        And I select key action type: "Request Escalation"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Alert status is "Escalation Requested"
    #Execute Escalate to Compliance action
        When I select key action type: "Escalate to Compliance"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
        Then I assert that Alert status is "Compliance Confirmation"
        And I select key action type: "Compliance Request Information"
        And I see following values in dropdown field
            | VALUE | DROPDOWN FIELD NAME |
            | Yes   | SEND_EMAIL_FLAG     |
            | No    | SEND_EMAIL_FLAG     |
        And I select value: "Yes" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
        And I assert that Alert is assigned to user "System User" on Alert Details Page
    # Check audit log
        When I navigate to "Audit Log" tab on TF Alert Details Page
        Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
        Then I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    # Email check
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see the element in email preview "From: System UserTo:"
    # Compliance Confirmation - No Email sent
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value              |
            | Date From       | 01/05/2009         |
            | Alert ID        | %W%                |
            | Active/Inactive | Active             |
            | Status          | New                |
            | Type/Sub-Type   | Payment Operations |
        And I select the first not locked Wlm Alert on the All Alerts Page
    #Execute Assign action
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
        And I select key action type: "Request Escalation"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Alert status is "Escalation Requested"
    #Execute Escalate to Compliance action
        When I select key action type: "Escalate to Compliance"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
        Then I assert that Alert status is "Compliance Confirmation"
        And I select key action type: "Compliance Request Information"
        And I see following values in dropdown field
            | VALUE | DROPDOWN FIELD NAME |
            | Yes   | SEND_EMAIL_FLAG     |
            | No    | SEND_EMAIL_FLAG     |
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
        And I assert that Alert is assigned to user "System User" on Alert Details Page
    # Check audit log
        When I navigate to "Audit Log" tab on TF Alert Details Page
        Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
        Then I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    # Email check
        And I click element by id: "WLM_AddEmail_EimInttab"
        And I assert that I can see any element with text "no rows found"
        Then I am logging out








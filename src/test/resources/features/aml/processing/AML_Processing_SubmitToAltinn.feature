@all
@common
@P1
@SubmitToAltinn
Feature: [AML][P1] Processing - Submit to Altinn and Enter Post Submission Data

  Background:
    Given I open environment

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  Scenario: [AC S1][AC S3] Submit to Altinn - Submit to Altinn and Enter Post Submission Data
    When I run test for following jira stories: "DNBPLATMIG-786,DNBPLATMIG-1094"
    And I log into application by login: "admin" and password: "password"
    When I run test for following jira stories: "DNBPLATMIG-812,DNBPLATMIG-1094"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    When I run test for following jira stories: "DNBPLATMIG-812,DNBPLATMIG-1019,DNBPLATMIG-1094"
    And I link to new Case with organization unit: "Norway Eiendom"
#  link Customer to case
    When I run test for following jira stories: "DNBPLATMIG-812,DNBPLATMIG-1094"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "%A%"
#   Create Altinn Report
    And I click element with label: "Case Details"
    And I create Altinn Report with caseReasons: "Annet"
    And I click element with label: "Case Details"
    When I run test for following jira stories: "DNBPLATMIG-1057"
#  Submit to Altinn, Extra check before Submitted a form to Altinn
    When I run test for following jira stories: "DNBPLATMIG-581,DNBPLATMIG-433,DNBPLATMIG-423,DNBPLATMIG-805"
    And I click AML Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    When I run test for following jira stories: "DNBPLATMIG-996"
    And I do not see button with label: "Altinn Accepted"
#   Returning to status "Under Investigation"
    When I run test for following jira stories: "DNBPLATMIG-581,DNBPLATMIG-433,DNBPLATMIG-423,DNBPLATMIG-805,DNBPLATMIG-1055,DNBPLATMIG-1020"
    And I click AML Key Action button with label: "Resubmit"
    And I select value: "Transient submission problem" from dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    #  Requirement has changed
#    When I run test for following jira stories: "DNBPLATMIG-581,DNBPLATMIG-433,DNBPLATMIG-423,DNBPLATMIG-805,DNBPLATMIG-1055"
#    And I select value: "Case incomplete" from dropdown list with name: "REASON_CODE"
#    And I enter value: "Test text" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I click AML Key Action button with label: "Resubmit"
##    And I click button with label: "Resubmit"
#    And I select value: "Transient submission problem" from dropdown list with name: "REASON_CODE"
#    And I enter value: "Test text 2" to text field: "COMMENT"
#    And I click button with label: "Save"
##   Create new Altinn report
#    And I create Altinn Report with caseReasons: "Annet"
#    And I click AML Key Action button with label: "Submit to Altinn"
#    And I click button with label: "Submit"
    And I see case status: "Pending Approval Altinn"
    And I wait, refresh and check status with name: "Altinn Accepted"
#  'Linked-Reported to Altinn' status is visible in Manual Alert Details
    When I run test for following jira stories: "DNBPLATMIG-581"
    And I click element with label: "Case Details"
    And I wait here for: "6" seconds
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CaseEntitiesAlerts"
    When I run test for following jira stories: "DNBPLATMIG-2854"
    And I see value: "Linked-Reported to Altinn" in field: "STATUS_RESOURCE_KEY"
#    And I click icon button with hint: "[Alt+B] Back"
#    And I click icon button with hint: "Link an Alert to the Case"
#    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "SELECT_ALERT" in section name: "Matching Alerts"
#    And I click button with label: "Save"
#    And I see value: "Linked-Reported to Altinn" in field: " STATUS_RESOURCE_KEY" in row: "2" in section name: "Current Alerts"
#    Altinn Form See forms for submitted Cases- DNBPLATMIG-430, 677, 786
    When I run test for following jira stories: "DNBPLATMIG-430,DNBPLATMIG-677,DNBPLATMIG-838,DNBPLATMIG-854"
    And I click element with label: "Case Details"
#  Altinn Form in tab
    When I run test for following jira stories: "DNBPLATMIG-1001,DNBPLATMIG-1142,DNBPLATMIG-430,DNBPLATMIG-677,DNBPLATMIG-838,DNBPLATMIG-854"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Form"
#    And I see page with title: "Altinn Form"
    When I run test for following jira stories: "DNBPLATMIG-430,DNBPLATMIG-838,DNBPLATMIG-854"
    And I see value: "BRANCH 0018" in Altinn Form
    When I run test for following jira stories: "DNBPLATMIG-430,DNBPLATMIG-838,DNBPLATMIG-854,DNBPLATMIG-1019"
    And I see value: "Norway Eiendom" in Altinn Form
    When I run test for following jira stories: "DNBPLATMIG-1055"
    And I see value: "Annet " in Altinn Form
    When I run test for following jira stories: "DNBPLATMIG-809,DNBPLATMIG-838,DNBPLATMIG-854"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Status"
    When I run test for following jira stories: "DNBPLATMIG-809,DNBPLATMIG-838,DNBPLATMIG-854,DNBPLATMIG-891"
    And I see value: "Submitted successfully" in field: "SUBMISSION_STATUS"
#  Enter Post Submission Data
    When I run test for following jira stories: "DNBPLATMIG-544,DNBPLATMIG-838,DNBPLATMIG-854"
    And I click AML Key Action button with label: "Enter Post Submission Data"
    And I enter value: "Test" to text field: "PS_CASE_NO_OKO"
    And I select value: "MT-report used for analysis" from dropdown list with name: "PS_DECISION_OKO"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-715,DNBPLATMIG-544"
    And I click element with label: "Case Details"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Post Submission Data"
    And I see value: "Test" in field: "cell_DNB_ALT_FullList_AltinnCaseReferenceStatic"
    And I see value: "MT-report used for analysis" in field: "cell_DNB_ALT_FullList_AltinnDecisionStatic"
    And I logout from application
    And I log into application by login: "admin" and password: "password"
    And I go to Case with id: "[CASE_NAME]"
    When I run test for following jira stories: "DNBPLATMIG-956,DNBPLATMIG-3279"
    And I select tab: "Audit" in Assemble and View Case Information menu
    And I select value: "Enter Post Submission Data" from dropdown list: "DNB_ACTION_CASE"
    And I select performed current date from
    And I select performed current date to
    And I store value in field: "ACTION_DATE_CASE_TO"
    And I click button with label: "Search"
    And I run test for following jira stories: "DNBPLATMIG-2945"
    And I see "1" rows in table with ID: "EIM_AuditLog_listTable"
    And I clear step specific jiras
    Then I see following values in table
      | VALUE                      | FIELD NAME                 | ROW NUMBER | SECTION NAME |
      | Enter Post Submission Data | cell_EIM_AuditLog_Action   | 1          | Audit Log    |
      | Altinn Accepted            | cell_EIM_AuditLog_ToStatus | 1          | Audit Log    |
    And I see part of value: "[ACTION_DATE_CASE_TO]" in field: "cell_DNB_AuditLogCase_Date" in row: "1" in section: "Audit Log"
    And I logout from application
    Then I am on login page


  @DNBPLATMIG-1038
  Scenario: Submit to Altinn - Altinn case must go to Altinn Review status from Feedback from Submission Failed status
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test for Submit to Altinn", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "26501050000"
    And I create Altinn Report with caseReasons: "Annet"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I wait, refresh and check status with name: "Submission Failed"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Status"
    And I see value: "Validation error from Altinn" in field: "SUBMISSION_STATUS"
    And I click button with label: "Feedback from Submission failed"
    And I see case status: "Altinn Review"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I click Key Action button with label: "Return for Update"
    And I select value: "Case incomplete" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
    When I run test for following jira stories: "DNBPLATMIG-1040"
    And I click Key Action button with label: "Create Altinn Report"
    And I select values: "Annet|Destinasjon|Dokumentasjon" from multi-choice list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I wait, refresh and check status with name: "Altinn Accepted"
    And I go to Altinn Form
    And I see value: "Annet Destinasjon Dokumentasjon " in Altinn Form
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-2984
#  Scenario Outline: Check Key action 'Return For Update' from status 'Pending Approval Altinn' (aml_norwegian_invest)
#    # Prepare
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
##    And I select menu option: "Administration->Authentication->Users" to call screen
##    And I enter value: "dnb_norwegian_aml_investigator" to filter field: "Login"
##    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
##    And I click on tab with label: "Details"
##    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
##    And I click button with label: "Save"
##    And I go to Home Page
#    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
#    And I store value in field: "CASE_NAME"
#    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
#    And I click Key Action button with label: "Create Altinn Report"
#    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
#    And I click button with label: "Save"
#    And I click Key Action button with label: "Assign"
#    And I enter value: "aml investigator" to text field: "USER_NAME"
#    And I select value: "Prg-NR_Norway_Eiendom_Altinn_Case-DNB" from dropdown list: "GROUP_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
#    And I click button with label: "Save"
#    And I click Key Action button with label: "Submit to Altinn"
#    And I click button with label: "Submit"
#    And I see case status: "Pending Approval Altinn"
#    # Test
#    And I logout from application
#    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
#    And I enter value: "[CASE_NAME]" to filter field: "Case Reference"
#    And I do not see any value in column name: "Submission Status" in section: "Case List"
#    And I do not see any value in column name: "Error Type" in section: "Case List"
#    And I do not see any value in column name: "Last Updated Timestamp" in section: "Case List"
#    And I click on link in row: "1" in field "CASE_REFERENCE" in section name: "Case List"
#    And I click Key Action button with label: "Resubmit"
#    And I click button with label: "Save"
#    And I see case status: "Altinn Review"
#    And I go to Home Page
#    And I enter value: "[CASE_NAME]" to filter field: "Case Reference"
#    And I see value: "Altinn Review" in field: "STATUS_NAME" in row: "1" in section name: "Case List"
#    And I do not see any value in column name: "Submission Status" in section: "Case List"
#    And I do not see any value in column name: "Error Type" in section: "Case List"
#    And I do not see any value in column name: "Last Updated Timestamp" in section: "Case List"
#    And I logout from application
#
#    Examples:
#      | domain                    |
#      | AML - Suspicious Activity |
#      | AML - Manual              |
#      | AML - External            |
#      | CDD - Customer Acceptance |
#      | CDD - ODD                 |
#      | WLM - Sanctions & PEP     |
#
#
#  @DNBPLATMIG-2984
#  Scenario Outline: Check Key action 'Return For Update' from status 'Pending Approval Altinn' (Employee Case user)
#    # Prepare
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
##    And I select menu option: "Administration->Authentication->Users" to call screen
##    And I enter value: "admin" to filter field: "Login"
##    And I enter value: "admin" to filter field: "First Name"
##    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
##    And I click on tab with label: "Details"
##    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
##    And I click button with label: "Save"
##    And I go to Home Page
#    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
#    And I store value in field: "CASE_NAME"
#    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
#    And I click Key Action button with label: "Assign"
#    And I enter value: "User EmplCase" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
#    And I click button with label: "Save"
#    And I click Key Action button with label: "Create Altinn Report"
#    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
#    And I click button with label: "Save"
#    And I click Key Action button with label: "Submit to Altinn"
#    And I click button with label: "Submit"
#    And I see case status: "Pending Approval Altinn"
#    # Test
#    And I logout from application
#    When I log into application by login: "user_case_all_empl_dom" and password: "Password1"
#    And I enter value: "[CASE_NAME]" to filter field: "Case Reference"
#    And I do not see any value in column name: "Submission Status" in section: "Case List"
#    And I do not see any value in column name: "Error Type" in section: "Case List"
#    And I do not see any value in column name: "Last Updated Timestamp" in section: "Case List"
#    And I click on link in row: "1" in field "CASE_REFERENCE" in section name: "Case List"
#    And I click Key Action button with label: "Resubmit"
#    And I click button with label: "Save"
#    And I see case status: "Altinn Review"
#    And I go to Home Page
#    And I enter value: "[CASE_NAME]" to filter field: "Case Reference"
#    And I see value: "Altinn Review" in field: " STATUS_NAME" in row: "1" in section name: "Case List"
#    And I do not see any value in column name: "Submission Status" in section: "Case List"
#    And I do not see any value in column name: "Error Type" in section: "Case List"
#    And I do not see any value in column name: "Last Updated Timestamp" in section: "Case List"
##    And I select menu option: "Administration->Authentication->Users" to call screen
##    And I enter value: "admin" to filter field: "Login"
##    And I enter value: "admin" to filter field: "First Name"
##    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
##    And I click on tab with label: "Details"
##    And I select value: "DNB_GenericHomePage" from dropdown list with name: "HOME_PAGE_ID"
##    And I click button with label: "Save"
#    And I logout from application
#
#    Examples:
#      | domain                  |
#      | AML - External Employee |
#      | AML - Employee          |
#      | CDD - Employee          |
#      | ODD - Employee          |
#      | WLM - Employee          |

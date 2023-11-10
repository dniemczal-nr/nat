@all
@aml
@P1
@SubmitToAltinn
Feature: [AML][P1] Processing - Submit to Altinn and Enter Post Submission Data

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-2945
    @DNBPLATMIG-3279
    @DNBPLATMIG-812
    @DNBPLATMIG-786
    @DNBPLATMIG-1094
    @DNBPLATMIG-1019
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-812][DNBPLATMIG-786][DNBPLATMIG-1094][DNBPLATMIG-1019] Submit to Altinn and Enter Post Submission Data - Linking Alert -> Case -> Customer
    When I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I am getting Alert ID from main content on Alert Details Page
    And I link to new Case with organization unit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "<linkedCust>"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

    Examples:
      | linkedCust       |
      | ABD ABD AL HAFIZ |

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  @DNBPLATMIG-812
  @DNBPLATMIG-786
  @DNBPLATMIG-1094
  @DNBPLATMIG-1019
  Scenario: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-812][DNBPLATMIG-786][DNBPLATMIG-1094][DNBPLATMIG-1019] Submit to Altinn and Enter Post Submission Data - Create Altinn Report
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I create Altinn Report with caseReasons: "Annet"
    Then I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action."
    And I logout from application

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  @DNBPLATMIG-1057
  @DNBPLATMIG-581
  @DNBPLATMIG-433
  @DNBPLATMIG-423
  @DNBPLATMIG-805
  @DNBPLATMIG-996
  Scenario: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-1057][DNBPLATMIG-581][DNBPLATMIG-433][DNBPLATMIG-423][DNBPLATMIG-805][DNBPLATMIG-996] Submit to Altinn and Enter Post Submission Data - Submit to Altinn
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I click AML Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    Then I see success containing message: "Workflow action completed."
    And I logout from application

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  @DNBPLATMIG-581
  @DNBPLATMIG-433
  @DNBPLATMIG-423
  @DNBPLATMIG-1055
  @DNBPLATMIG-805
  @DNBPLATMIG-1020
  Scenario: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-581][DNBPLATMIG-1055][DNBPLATMIG-433][DNBPLATMIG-423][DNBPLATMIG-805][DNBPLATMIG-1020] Submit to Altinn and Enter Post Submission Data - Resubmit
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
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
    Then I see case status: "Pending Approval Altinn"
    And I logout from application

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  @DNBPLATMIG-2854
  Scenario: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-2854] Submit to Altinn and Enter Post Submission Data - Validating Alert status
    When I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I wait, refresh and check status with name: "Altinn Accepted"
    And I wait here for: "6" seconds
    Then I see value: "Linked-Reported to Altinn" in field: "pairRight fieldspan_AML__Status"
#    And I click icon button with hint: "[Alt+B] Back"
#    And I click icon button with hint: "Link an Alert to the Case"
#    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "SELECT_ALERT" in section name: "Matching Alerts"
#    And I click button with label: "Save"
#    And I see value: "Linked-Reported to Altinn" in field: " STATUS_RESOURCE_KEY" in row: "2" in section name: "Current Alerts"
#    Altinn Form See forms for submitted Cases- DNBPLATMIG-430, 677, 786
    And I logout from application

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  @DNBPLATMIG-430
  @DNBPLATMIG-677
  @DNBPLATMIG-838
  @DNBPLATMIG-854
  @DNBPLATMIG-1001
  @DNBPLATMIG-1142
  @DNBPLATMIG-1019
  @DNBPLATMIG-1055
  Scenario: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-430][DNBPLATMIG-677][DNBPLATMIG-838][DNBPLATMIG-854][DNBPLATMIG-1001][DNBPLATMIG-1142][DNBPLATMIG-1019][DNBPLATMIG-1055] Submit to Altinn and Enter Post Submission Data - Altinn Form
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Form"
    Then I see value: "Norway Eiendom" in Altinn Form
    Then I see value: "Annet " in Altinn Form
    And I logout from application

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  @DNBPLATMIG-809
  @DNBPLATMIG-838
  @DNBPLATMIG-854
  @DNBPLATMIG-891
  Scenario: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-809][DNBPLATMIG-838][DNBPLATMIG-854][DNBPLATMIG-891] Submit to Altinn and Enter Post Submission Data - Altinn Status
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Status"
    Then I see value: "Submitted successfully" in field: "pairRight fieldspan_DNB_ALT_SubmissionStatus"
    And I logout from application

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  @DNBPLATMIG-544
  @DNBPLATMIG-838
  @DNBPLATMIG-854
  @DNBPLATMIG-715
  Scenario: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-544][DNBPLATMIG-838][DNBPLATMIG-854][DNBPLATMIG-715] Submit to Altinn and Enter Post Submission Data - Enter Post Submission Data
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I click AML Key Action button with label: "Enter Post Submission Data"
    And I enter value: "Test" to text field: "PS_CASE_NO_OKO"
    And I select value: "MT-report used for analysis" from dropdown list with name: "PS_DECISION_OKO"
    And I click button with label: "Save"
    And I click element with label: "Case Details"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Post Submission Data"
    Then I see value: "Test" in field: "cell_DNB_ALT_FullList_AltinnCaseReferenceStatic"
    And I see value: "MT-report used for analysis" in field: "cell_DNB_ALT_FullList_AltinnDecisionStatic"
    And I logout from application

  @DNBPLATMIG-2945
  @DNBPLATMIG-3279
  @DNBPLATMIG-544
  @DNBPLATMIG-838
  @DNBPLATMIG-854
  @DNBPLATMIG-715
  Scenario: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-544][DNBPLATMIG-838][DNBPLATMIG-854][DNBPLATMIG-715] Submit to Altinn and Enter Post Submission Data - Validating Post Submission Data in Audit Log
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select tab: "Audit" in Assemble and View Case Information menu
    And I select value: "Enter Post Submission Data" from dropdown list: "DNB_ACTION_CASE"
    And I select performed current date from
    And I select performed current date to
    And I store value in field: "ACTION_DATE_CASE_TO"
    And I click button with label: "Search"
    Then I see "1" rows in table with ID: "EIM_AuditLog_listTable"
    And I see following values in table
      | VALUE                      | FIELD NAME                 | ROW NUMBER | SECTION NAME |
      | Enter Post Submission Data | cell_EIM_AuditLog_Action   | 1          | Audit Log    |
      | Altinn Accepted            | cell_EIM_AuditLog_ToStatus | 1          | Audit Log    |
    And I see value: "[ACTION_DATE_CASE_TO]" in field: "cell_DNB_AuditLogCase_Date" in row: "1" in section: "Audit Log"
    And I logout from application

  @DNBPLATMIG-1038
  Scenario Outline: [DNBPLATMIG-1038] Altinn case must go to Altinn Review status from Feedback from Submission Failed status - Altinn Submission Failed
    When I create new Case with narrativeCase: "Test for Submit to Altinn", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I am getting Case ID from main content on Case Details Page
    And I link Case to New Customer as Main Subject with customerId: "<custID>"
    And I create Altinn Report with caseReasons: "Annet"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I wait, refresh and check status with name: "Submission Failed"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Status"
    Then I see value: "Validation error from Altinn" in field: "pairRight fieldspan_DNB_ALT_SubmissionStatus"
    When I click button with label: "Feedback from Submission failed"
    Then I see case status: "Altinn Review"
    And I logout from application

    Examples:
      | custID      |
      | 26501050000 |

  @DNBPLATMIG-1038
  Scenario: [DNBPLATMIG-1038] Altinn case must go to Altinn Review status from Feedback from Submission Failed status - Unlinking Customer from a Case
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    Then I see success containing message: "Workflow action completed."
    And I logout from application

  @DNBPLATMIG-1038
  Scenario: [DNBPLATMIG-1038] Altinn case must go to Altinn Review status from Feedback from Submission Failed status - Return for Update Key Action
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I click Key Action button with label: "Return for Update"
    And I select value: "Case incomplete" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I logout from application

  @DNBPLATMIG-1038
  Scenario Outline: [DNBPLATMIG-1038] Altinn case must go to Altinn Review status from Feedback from Submission Failed status - Linking Case to Customer <custName>
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I link Case to New Customer as Main Subject with customerName: "<custName>"
    And I logout from application

    Examples:
      | custName |
      | %RUDD%   |

  @DNBPLATMIG-1038
  Scenario: [DNBPLATMIG-1038] Altinn case must go to Altinn Review status from Feedback from Submission Failed status - Submit to Altinn
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I run test for following jira stories: "DNBPLATMIG-1040"
    And I click Key Action button with label: "Create Altinn Report"
    And I select values: "Annet|Destinasjon|Dokumentasjon" from multi-choice list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I wait, refresh and check status with name: "Altinn Accepted"
    And I go to Altinn Form
    Then I see value: "Annet Destinasjon Dokumentasjon " in Altinn Form
    And I logout from application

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

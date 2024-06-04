@all
@aml
@P1
@amlWithAdmin
@SubmitToAltinn
Feature: [AML][P1] AML - Submit to Altinn and Enter Post Submission Data

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    #DNBPLATMIG-2783 and DNBPLATMIG-2944 covered by below scenarios

  # Alert created in prerequirements

  @DNBPLATMIG-2945
    @DNBPLATMIG-3279
    @DNBPLATMIG-812
    @DNBPLATMIG-786
    @DNBPLATMIG-1094
    @DNBPLATMIG-1019
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-2945][DNBPLATMIG-3279][DNBPLATMIG-812][DNBPLATMIG-786][DNBPLATMIG-1094][DNBPLATMIG-1019] Submit to Altinn and Enter Post Submission Data - Linking Alert -> Case -> Customer
    When I go to Alert with description: "DNBPLATMIG-2945"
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
    And I wait for status Altinn Accepted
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
    Then I wait for status Altinn Accepted
    When I click AML Key Action button with label: "Enter Post Submission Data"
    And I enter value: "Test" to text field: "PS_CASE_NO_OKO"
    And I select value: "MT-report used for analysis" from dropdown list with name: "PS_DECISION_OKO"
    And I click button with label: "Save"
    And I click element with label: "Case Details"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Post Submission Data"
    Then I see value: "Test" in field: "cell_DNB_ALT_FullList_AltinnCaseReferenceStatic" in the table
    And I see value: "MT-report used for analysis" in field: "cell_DNB_ALT_FullList_AltinnDecisionStatic" in the table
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

  @DNBPLATMIG-34
  @DNBPLATMIG-test
  @alamakota1
  Scenario: A test for NetReveal Login
    When I send ssh command: "ls -l"
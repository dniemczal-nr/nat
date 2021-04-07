@ignore
@REVIEW_ME
@ignore
@all
@common
@P1
@SubmitToAltinn
Feature: [AML][P1] Processing - Submit to Altinn and Enter Post Submission Data

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario:  Submit to Altinn - Submit to Altinn and Enter Post Submission Data
    When I run test for following jira stories: "DNBPLATMIG-786,DNBPLATMIG-1094"
    And I log into application by login: "admin" and password: "password"
#    DNBPLATMIG-786 - Transactions related to Cases for Altinn should be visible in Altinn Form
#    And I select menu option: "Back Office->Transactions" to call screen
#    And I enter value: "TXN-NUM-121-20090105" to text field: "SOURCE_TXN_NUM"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field " SOURCE_TXN_NUM" in section: "List View"
#    And I click element with label: "Cases"
#    And I click icon button with hint: "Create a new Case on this transaction"
#    And I enter value: "Test Case" to text field: "CASE_NAME"
#    And I enter value: "Test Case" to text field: "CASE_NARRATIVE"
#    And I select value: "SMNO" from dropdown list with name: "ORGANIZATION_UNIT"
#    And I click button with label: "Continue"
#    And I select value: "High" from dropdown list with name: "CASE_RISK"
#    And I click button with label: "Save"
#    And I click button with label: "Change Reported By"
#    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
#    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-812,DNBPLATMIG-1094"
    And I create new Alert with alertDescription: "test", type: "AML", organizationUnit: "Norway Eiendom", score: "99"
    When I run test for following jira stories: "DNBPLATMIG-812,DNBPLATMIG-1019,DNBPLATMIG-1094"
    And I link to new Case with organization unit: "Norway Eiendom"
#  link Customer to case
    When I run test for following jira stories: "DNBPLATMIG-812,DNBPLATMIG-1094"
    And I link Case to New Customer as Main Subject with customerName: "%A%"
#   Create Altinn Report
    And I click element with label: "Case Details"
    And I create Altinn Report with caseReasons: "Annet"
    And I click element with label: "Case Details"
    When I run test for following jira stories: "DNBPLATMIG-1057"
    Then Button with label: "Update Case Details" is disabled
#  Submit to Altinn, Extra check before Submitted a form to Altinn
    When I run test for following jira stories: "DNBPLATMIG-581,DNBPLATMIG-433,DNBPLATMIG-423,DNBPLATMIG-805"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    When I run test for following jira stories: "DNBPLATMIG-996"
    And I do not see button with label: "Altinn Accepted"
#   Returning to status "Under Investigation"
    When I run test for following jira stories: "DNBPLATMIG-581,DNBPLATMIG-433,DNBPLATMIG-423,DNBPLATMIG-805,DNBPLATMIG-1055,DNBPLATMIG-1020"
    And I hove over element with title: "Resubmit"
    And I click button with label: "Return for Update"
    When I run test for following jira stories: "DNBPLATMIG-581,DNBPLATMIG-433,DNBPLATMIG-423,DNBPLATMIG-805,DNBPLATMIG-1055"
    And I select value: "Case incomplete" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test text" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Return for Update"
#    And I click button with label: "Return for Update"
    And I select value: "Case incomplete" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test text 2" to text field: "COMMENT"
    And I click button with label: "Save"
#   Create new Altinn report
    And I create Altinn Report with caseReasons: "Annet"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I wait, refresh and check status with name: "Altinn Accepted"
#  'Linked-Reported to Altinn' status is visible in Manual Alert Details
    When I run test for following jira stories: "DNBPLATMIG-581"
    And I click element with label: "Case Details"
    And I wait here for: "6" seconds
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CaseEntitiesAlerts"
    And I see value: "Linked-Reported to Altinn" in field: "STATUS_RESOURCE_KEY"
#    Altinn Form See forms for submitted Cases- DNBPLATMIG-430, 677, 786
    When I run test for following jira stories: "DNBPLATMIG-430,DNBPLATMIG-677,DNBPLATMIG-838,DNBPLATMIG-854"
    And I click icon button with hint: "[Alt+B] Back"
    And I click element with label: "Case Details"
#  Altinn Form in tab
    When I run test for following jira stories: "DNBPLATMIG-1001,DNBPLATMIG-1142,DNBPLATMIG-430,DNBPLATMIG-677,DNBPLATMIG-838,DNBPLATMIG-854"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Form"
    And I see page with title: "Altinn Form"
    When I run test for following jira stories: "DNBPLATMIG-430,DNBPLATMIG-838,DNBPLATMIG-854"
    And I see value: "BRANCH 0018" in Altinn Form
    When I run test for following jira stories: "DNBPLATMIG-430,DNBPLATMIG-838,DNBPLATMIG-854,DNBPLATMIG-1019"
    And I see value: "Norway Eiendom" in Altinn Form
    When I run test for following jira stories: "DNBPLATMIG-1055"
    And I see value: "ANNET " in Altinn Form
    When I run test for following jira stories: "DNBPLATMIG-809,DNBPLATMIG-838,DNBPLATMIG-854"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Status"
    When I run test for following jira stories: "DNBPLATMIG-809,DNBPLATMIG-838,DNBPLATMIG-854,DNBPLATMIG-891"
    And I see value: "Submitted successfully" in field: "SUBMISSION_STATUS"
#  Enter Post Submission Data
    When I run test for following jira stories: "DNBPLATMIG-544,DNBPLATMIG-838,DNBPLATMIG-854"
    And I click button with label: "Enter Post Submission Data"
    And I enter value: "Test" to text field: "PS_CASE_NO_OKO"
    And I select value: "MT-report used for analysis" from dropdown list with name: "PS_DECISION_OKO"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-715,DNBPLATMIG-544"
    And I click element with label: "Case Details"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Post Submission Data"
    And I see value: "Test" in field: "PS_CASE_NO_OKO"
    And I see value: "MT-report used for analysis" in field: "PS_DECISION_OKO"
    And I click element with label: "Case Details"
    When I run test for following jira stories: "DNBPLATMIG-956"
    And I hove over element with title: "Case Details"
    And I click on link with text: "Audit"
    And I select value: "Enter Post Submission Data" from dropdown list with name: "ACTION"
    And I click button with label: "Search"
    And I see following values in table
      | VALUE                      | FIELD NAME                 | ROW NUMBER | SECTION NAME |
      | Enter Post Submission Data | cell_EIM_AuditLog_Action   | 1          | Audit Log    |
      | Altinn Accepted            | cell_EIM_AuditLog_ToStatus | 1          | Audit Log    |
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-34
  Scenario:  Submit to Altinn - Altinn case must go to Altinn Review status from Feedback from Submission Failed status
    When I run test for following jira stories: "DNBPLATMIG-1038"
    And I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "Test for Submit to Altinn", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "27601050000"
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
    And I link Case to Test for autosearch after Reassign for Investigation and Dual Controlew Customer as Main Subject with customerName: "%B%"
    And I click Key Action button with label: "Return for Update"
    And I select value: "Case incomplete" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-1040"
    And I click Key Action button with label: "Create Altinn Report"
    And I select values: "Annet|Destinasjon|Dokumentasjon" from multi-choice list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I wait, refresh and check status with name: "Altinn Accepted"
    And I go to Altinn Form
    And I see value: "ANNET DESTINASJON DOKUMENTASJON " in Altinn Form
    And I select menu option: "Logout" to call screen
    Then I am on login page

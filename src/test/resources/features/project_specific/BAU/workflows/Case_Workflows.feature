@all
@common
@P2
@CaseWorkflowsBAU
Feature: [BAU][P2] Case Workflow

  Background:
    Given I open environment

  @DNBES-24
    @DNBPLATMIG-2989
  Scenario Outline: [BAU] [AC S1] Case Workflow - Altinn review status case can be closed and reopened in key actions
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
    And I create Altinn Report with caseReasons: "Annet"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.AML.CASE.STATUS.ALTINN_REVIEW.ACTIONS"
    And I click AML Key Action button with label: "Close"
    And I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Not suspicious      | REASON_CODE         |
      | Other               | REASON_CODE         |
      | Previously reported | REASON_CODE         |
    And I click button with label: "Save"
    Then I see case status: "Closed"
    And I click AML Key Action button with label: "Re-Open"
    And I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Not suspicious      | REASON_CODE         |
      | Other               | REASON_CODE         |
      | Previously reported | REASON_CODE         |
    And I click button with label: "Save"
    Then I see case status: "Altinn Review"
    And I logout from application
    Then I am on login page

    Examples:
      | domain                    |
      | AML - Suspicious Activity |
      | AML - Manual              |
      | AML - Employee            |
      | AML - External            |
      | AML - External Employee   |
      | CDD - Customer Acceptance |
      | CDD - Employee            |
      | CDD - ODD                 |
      | ODD - Employee            |
      | WLM - Sanctions & PEP     |
      | WLM - Employee            |

  @DNBES-17
  Scenario: Case Workflow - The text field and reason drop down must not be mandatory in following key actions: Return for update, Closing a case, Reassigning a case, Reopening case
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
    And I reassign case with username: "userek test"
    And I click AML Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I click AML Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    And I click AML Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I click AML Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I click Key Action button with label: "Return for Update"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I select value: "Finland SME" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Update Case Details"
    And I click Key Action button with label: "Report to Regulator"
    And I click button with label: "Save"
    And I see case status: "Reported"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click Key Action button with label: "Report to Regulator"
    And I click button with label: "Save"
    And I see case status: "Reported"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Reported and Closed"
    And I logout from application
    Then I am on login page

  @DNBES-17
  Scenario: Case Workflow - The text field and reason drop down must not be mandatory in following multiple actions: Reassigning a case
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Cases" to call screen
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click on link with text: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AssignUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I see value: "userek test" in field: " ASSIGNED_TO" in row: "1" in section name: "Matching Cases"
    And I logout from application
    Then I am on login page


  @DNBES-23
  Scenario: Case Workflow - Altinn accepted timestamp should be present
    When I log into application by login: "admin" and password: "password"
    And I create case with type: "AML - Suspicious Activity" and Submit to Altinn
    And I click element with label: "Case Details"
    And I store value in field: "STATUS_TIMESTAMP"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Status"
    And I store value in field: "STATUS_TIMESTAMP"
    And I logout from application



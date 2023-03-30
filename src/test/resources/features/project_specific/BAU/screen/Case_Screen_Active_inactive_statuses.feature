@all
@common
@P2
@CaseScreenActiveInactiveStatuses
Feature: [BAU][P2] Case Screen

  Background:
    Given I open environment

  @DNBES-16
  Scenario: Case Screen - The Change Case Type and Change Reported By buttons must be active, but inactive when status is Altinn Accepted and Closed
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Denmark LC"
    And I link Case to New Customer as Main Subject with customerName: "* "
    And I see case status: "Under Investigation"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I click button with label: "Change Reported By"
    And I enter value: "BA86765" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "111" to text field: "DNB_REPORTING_BRANCH"
    And I click button with label: "Save"
    And I select value: "Low" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    And I see success containing message: "Workflow action completed."
    And I click Key Action button with label: "Report to Regulator"
    And I click button with label: "Save"
    Then I see html attribute: disabledButton in button with label: "Change Case Type"
    Then I see html attribute: disabledButton in button with label: "Change Reported By"
    Then I see html attribute: disabledButton in button with label: "Update Case Details"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click button with label: "Change Case Type"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "Test" to text field: "CASE_DESCRIPTION"
    And I click button with label: "Continue"
    And I click button with label: "Save"
    And I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Change Reported By"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "112" to text field: "DNB_REPORTING_BRANCH"
    And I click button with label: "Save"
    And I click button with label: "Change Case Type"
    And I select value: "Norway LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "Test" to text field: "CASE_DESCRIPTION"
    And I click button with label: "Continue"
    And I click button with label: "Save"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    And I see success containing message: "Workflow action completed."
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see html attribute: disabledButton in button with label: "Change Case Type"
    Then I see html attribute: disabledButton in button with label: "Change Reported By"
    Then I see html attribute: disabledButton in button with label: "Update Case Details"
    And I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I click Key Action button with label: "Return for Update"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see html attribute: disabledButton in button with label: "Change Case Type"
    Then I see html attribute: disabledButton in button with label: "Change Reported By"
    Then I see html attribute: disabledButton in button with label: "Update Case Details"
    And I logout from application
    Then I am on login page

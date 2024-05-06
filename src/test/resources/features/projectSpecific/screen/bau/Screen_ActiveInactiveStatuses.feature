@all
@screen
@P2
@CaseScreenActiveInactiveStatuses
Feature: [BAU][P2][DNBES-16] Screen BAU - Active Inactive statuses

  Background:
    Given I open environment

  @DNBES-16
  Scenario Outline: The Change Case Type and Change Reported By buttons must be active, but inactive when status is Altinn Accepted and Closed
    When I log into application by login: "admin" and password: "password"
    And I go to Case with alternate identifier: "<altID>"
    And I link Case to New Customer as Main Subject with customerName: "* "
    Then I see case status: "Under Investigation"
    When I select tab: "Case Details" in Assemble and View Case Information menu
    And I click button with label: "Change Reported By"
    And I enter value: "BA86765" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "111" to text field: "DNB_REPORTING_BRANCH"
    And I click button with label: "Save"
    And I select value: "Low" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    Then I see success containing message: "Workflow action completed."
    When I click Key Action button with label: "Report to Regulator"
    And I click button with label: "Save"
    Then I see html attribute: disabledButton in button with label: "Change Case Type"
    And I see html attribute: disabledButton in button with label: "Change Reported By"
    And I see html attribute: disabledButton in button with label: "Update Case Details"
    When I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    When I click button with label: "Change Case Type"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "Test" to text field: "CASE_DESCRIPTION"
    And I click button with label: "Continue"
    And I click button with label: "Save"
    And I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Change Reported By"
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "112" to text field: "DNB_REPORTING_BRANCH"
    And I click button with label: "Save"
    And I click button with label: "Change Case Type"
    And I select value: "Norway LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "Test" to text field: "CASE_DESCRIPTION"
    And I click button with label: "Continue"
    And I click button with label: "Save"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    Then I see success containing message: "Workflow action completed."
    When I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see html attribute: disabledButton in button with label: "Change Case Type"
    And I see html attribute: disabledButton in button with label: "Change Reported By"
    And I see html attribute: disabledButton in button with label: "Update Case Details"
    When I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I click Key Action button with label: "Return for Update"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see html attribute: disabledButton in button with label: "Change Case Type"
    And I see html attribute: disabledButton in button with label: "Change Reported By"
    And I see html attribute: disabledButton in button with label: "Update Case Details"
    And I logout from application

    Examples:
      | altID      |
      | DNBES-16-1 |

@all
@aml
@P2
@Aml_AbilityToMultiselectAlertsAndAssignToMeAllAlerts

Feature: [AML][P2][DNBPLATMIG-787] Ability to multi-select alerts and "Assign to me" in "All alerts"

  # Assign to me mass action for different domains was checked in different feature files, so here only AML is provided
  Background:
    Given I open environment

  @DNBPLATMIG-787
  Scenario: Creating new alerts
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I create new Alert with alertDescription: "DNBPLATMIG-787", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I create new Alert with alertDescription: "DNBPLATMIG-787", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I logout from application

  @DNBPLATMIG-787
  Scenario: Assign to me mass action
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "19/11/2000" to text field: "CREATION_TIMESTAMP_FROM"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "DNBPLATMIG-787" to filter field: "Description"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I click icon button with hint: "Assign To Me"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-787
  Scenario: Validation in My Alerts Page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "DNBPLATMIG-787" to filter field: "Description"
    Then I see: "2" rows in section: "My Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "My Alerts"
    Then I see value: "admin lastname" in field: "pairRight fieldspan_AML__AssignedTo"
    And I logout from application
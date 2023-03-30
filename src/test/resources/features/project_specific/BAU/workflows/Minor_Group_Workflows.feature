@all
@common
@P2
@MinorGroupWorkflowsBAU
Feature: [BAU][P2] Minor Group Workflow

  Background:
    Given I open environment

  @DNBES-259
  Scenario: Minor Group Workflow - Key Actions in Minor Group
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Minor Groups->Create Minor Group" to call screen
    And I enter value: "TestMinorGroup" to text field: "NAME"
    And I click button with label: "Save"
    And I see value: "admin lastname" in field: "ASSIGNEDTO"
    And I see Minor Group status: "New"
    And I click button with label: "Assign (Single Action)"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I see value: "userek test" in field: "ASSIGNEDTO"
    And I logout from application


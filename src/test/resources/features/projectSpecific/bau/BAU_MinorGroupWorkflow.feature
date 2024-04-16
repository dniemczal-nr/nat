@all
@bau
@P2
@MinorGroupWorkflowsBAU

Feature: [BAU][P2][DNBES-259] BAU - Minor Group Workflow

  Background:
    Given I open environment

  @DNBES-259
  Scenario Outline: Key Actions in Minor Group
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Minor Groups" to call screen
    And I enter value: "<minorGroupName>" to text field: "MINORGROUP_NAME"
    And I click button with label: "Search"
    Then I see value: "admin lastname" in field: "cell_EIM_AssignedTo" in the table
    And I see value: "New" in field: "cell_EIM_StatusResourceKey_internationalized" in the table
    When I click on link in row: "1" in field "cell_EIM_Name" in section name: "Matching Minor Groups"
    And I click button with label: "Assign (Single Action)"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    And I see value: "userek test" in field: "pairRight fieldspan_EIM_CreateMinorGroupDetails_AssignedTo"

    Examples:
      | minorGroupName |
      | DNBES-259      |


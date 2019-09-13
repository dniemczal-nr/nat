#mvn clean verify -Dtags="@CheckStatusChangeAfterCloseActionFoUserWithoutPermissionOtherGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3


Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_15
  @CheckStatusChangeAfterCloseActionFoUserWithPermission
  Scenario Outline: Checking if user with permissions can properly perform 'Close' Key Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" on All Cases Page
    And I am clicking on Case Name to see Case Details
    And I select key action type: "Close" depending on the status "Case QA"
    And I enter the comment on Action Comment Section for action "Close" on Case Details Page
    Then The Case status should be: "Stored as Not Suspicious"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user              |
      | admin             |
      | quality_assurance |


  @AML_CASE_WORKFLOW_ACTION_15
  @CheckStatusChangeAfterCloseActionFoUserWithoutPermissionBusinessGroup
  Scenario Outline: Checking if user without permissions can properly perform 'Close' Key Action - business group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_15
  @CheckStatusChangeAfterCloseActionFoUserWithoutPermissionOtherGroup
  Scenario Outline: Checking if user without permissions can properly perform 'Close' Key Action - other group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" on All Cases Page
    And I am clicking on Case Name to see Case Details
    Then I am not able to select key action type: "Close"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user                    |
      | aml_governance          |
      | aml_governance2         |
      | group_delegate          |
      | reviewer                |
      | quality_assurance_local |
      | aml_analyst             |
      | aml_officer             |
#mvn clean verify -Dtags="@CheckStatusChangeAfterReopenActionFoUserWithoutPermissionOtherGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3


Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_10
  @CheckStatusChangeAfterReopenActionFoUserWithPermission
  Scenario Outline: Checking if user with permissions can properly perform 'Reopen' Key Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Case Name to see Case Details
    And I select key action type: "Reopen" depending on the status "<status>"
    And I enter the comment on Action Comment Section for action "Reopen" on Case Details Page
    Then The Case status should be: "Under Investigation"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status                     |
      | admin       | Proposed as Suspicious     |
      | admin       | Proposed as Not Suspicious |
      | aml_officer | Proposed as Suspicious     |
      | aml_officer | Proposed as Not Suspicious |
      | aml_analyst | Proposed as Suspicious     |
      | aml_analyst | Proposed as Not Suspicious |


  @AML_CASE_WORKFLOW_ACTION_10
  @CheckStatusChangeAfterReopenActionFoUserWithoutPermissionBusinessGroup
  Scenario Outline: Checking if user without permissions can properly perform 'Reopen' Key Action - business group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_10
  @CheckStatusChangeAfterReopenActionFoUserWithoutPermissionOtherGroup
  Scenario Outline: Checking if user without permissions can properly perform 'Reopen' Key Action - other group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Case Name to see Case Details
    Then I am not able to select key action type: "Reopen"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user                    | status                     |
      | aml_governance          | Proposed as Suspicious     |
      | aml_governance          | Proposed as Not Suspicious |
      | reviewer                | Proposed as Suspicious     |
      | reviewer                | Proposed as Not Suspicious |
      | aml_governance2         | Proposed as Suspicious     |
      | aml_governance2         | Proposed as Not Suspicious |
      | group_delegate          | Proposed as Suspicious     |
      | group_delegate          | Proposed as Not Suspicious |
      | quality_assurance       | Proposed as Suspicious     |
      | quality_assurance       | Proposed as Not Suspicious |
      | quality_assurance_local | Proposed as Suspicious     |
      | quality_assurance_local | Proposed as Not Suspicious |
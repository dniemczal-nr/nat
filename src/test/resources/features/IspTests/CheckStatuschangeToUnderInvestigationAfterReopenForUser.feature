#mvn clean verify -Dtags="@CheckStatusChangeAfterReopenActionFoUserWithoutPermissionOtherGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases


Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @CheckStatusChangeAfterReopenActionFoUserWithPermission
  Scenario Outline: Checking if user can change case status depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>"
    And I am clicking on Case Name to see Case Details
    And I select key action type: "Reopen" depending on the status "<status>"
    And I enter the comment on Action Comment Section for action "Reopen"
    And The Case status should be: "Under Investigation"
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status                     |
      | admin       | Proposed as Suspicious     |
      | admin       | Proposed as Not Suspicious |
      | aml_officer | Proposed as Suspicious     |
      | aml_officer | Proposed as Not Suspicious |
      | aml_analyst | Proposed as Suspicious     |
      | aml_analyst | Proposed as Not Suspicious |


  @CheckStatusChangeAfterReopenActionFoUserWithoutPermissionBusinessGroup
  Scenario Outline: Checking if user can change case status depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I not able to access all cases as business group
    Then I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @CheckStatusChangeAfterReopenActionFoUserWithoutPermissionOtherGroup
  Scenario Outline: Checking if user can change case status depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>"
    And I am clicking on Case Name to see Case Details
    Then And I not able to select key action type: "Reopen" depending on the "<status>"
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user              | status                    |
      | aml_governance    | Proposed as Suspicious     |
      | aml_governance    | Proposed as Not Suspicious |
      | reviewer          | Proposed as Suspicious     |
      | reviewer          | Proposed as Not Suspicious |
      | aml_governance2   | Proposed as Suspicious     |
      | aml_governance2   | Proposed as Not Suspicious |
      | group_delegate    | Proposed as Suspicious     |
      | group_delegate    | Proposed as Not Suspicious |
      | quality_assurance | Proposed as Suspicious     |
      | quality_assurance | Proposed as Not Suspicious |
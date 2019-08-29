#mvn clean verify -Dtags="@CheckStatusChangeAfterPurposeAsSuspiciousOrNotSuspiciousActionFoUserWithoutPermissionOtherGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases


Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @CheckStatusChangeAfterPurposeAsSuspiciousOrNotSuspiciousActionFoUserWithPermission
  Scenario Outline: Checking if user can change case status depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation"
    And I am clicking on Case Name to see Case Details
    And I select key action type: "<action type>" depending on the status "<action type>"
    And I enter the comment on Action Comment Section for action "<action type>"
    And The Case status should be: "<action type>"
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        | action type               |
      | admin       | Propose as Suspicious     |
      | admin       | Propose as Not Suspicious |
      | aml_officer | Propose as Suspicious     |
      | aml_officer | Propose as Not Suspicious |
      | aml_analyst | Propose as Suspicious     |
      | aml_analyst | Propose as Not Suspicious |


  @CheckStatusChangeAfterPurposeAsSuspiciousOrNotSuspiciousActionFoUserWithoutPermissionBusinessGroup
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


  @CheckStatusChangeAfterPurposeAsSuspiciousOrNotSuspiciousActionFoUserWithoutPermissionOtherGroup
  Scenario Outline: Checking if user can change case status depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation"
    And I am clicking on Case Name to see Case Details
    Then And I not able to select key action type: "<action type>" depending on the "<action type>"
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user              | action type               |
      | aml_governance    | Propose as Suspicious     |
      | aml_governance    | Propose as Not Suspicious |
      | reviewer          | Propose as Suspicious     |
      | reviewer          | Propose as Not Suspicious |
      | aml_governance2   | Propose as Suspicious     |
      | aml_governance2   | Propose as Not Suspicious |
      | group_delegate    | Propose as Suspicious     |
      | group_delegate    | Propose as Not Suspicious |
      | quality_assurance | Propose as Suspicious     |
      | quality_assurance | Propose as Not Suspicious |

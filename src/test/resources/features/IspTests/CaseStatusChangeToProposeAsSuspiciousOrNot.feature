#mvn clean verify -Dtags="@CheckStatusChangeAfterPurposeAsSuspiciousOrNotSuspiciousActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3


Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment
  @AML_CASE_WORKFLOW_ACTION_8
  @AML_CASE_WORKFLOW_ACTION_9
  @CheckStatusChangeAfterPurposeAsSuspiciousOrNotSuspiciousActionFoUserWithPermission
  Scenario Outline: Checking if user with permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" on All Cases Page
    And I am clicking on Case Name to see Case Details
    And I select key action type: "<action type>" depending on the status "<action type>"
    And I enter the comment on Action Comment Section for action "<action type>" on Case Details Page
    Then The Case status should be: "<action type>"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user        | action type               |
      #AML_CASE_WORKFLOW_ACTION_8
      | admin       | Propose as Not Suspicious |
      | aml_officer | Propose as Not Suspicious |
      | aml_analyst | Propose as Not Suspicious |
      #AML_CASE_WORKFLOW_ACTION_9
      | admin       | Propose as Suspicious     |
      | aml_officer | Propose as Suspicious     |
      | aml_analyst | Propose as Suspicious     |


  @AML_CASE_WORKFLOW_ACTION_8
  @AML_CASE_WORKFLOW_ACTION_9
  @CheckStatusChangeAfterPurposeAsSuspiciousOrNotSuspiciousActionFoUserWithoutPermissionBusinessGroup
  Scenario Outline: Checking if user without permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions - business group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_8
  @AML_CASE_WORKFLOW_ACTION_9
  @CheckStatusChangeAfterPurposeAsSuspiciousOrNotSuspiciousActionFoUserWithoutPermissionOtherGroup
  Scenario Outline: Checking if user without permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions - other group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" on All Cases Page
    And I am clicking on Case Name to see Case Details
    Then I am not able to select key action type: "<action type>"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user                    | action type                |
      #AML_CASE_WORKFLOW_ACTION_8
      | aml_governance          | Propose as Not Suspicious  |
      | reviewer                | Propose as Not Suspicious  |
      | aml_governance2         | Propose as Not Suspicious  |
      | group_delegate          | Propose as Not Suspicious  |
      | quality_assurance       | Propose as Not Suspicious  |
      | quality_assurance_local | Proposed as Not Suspicious |
      #AML_CASE_WORKFLOW_ACTION_9
      | aml_governance          | Propose as Suspicious      |
      | reviewer                | Propose as Suspicious      |
      | aml_governance2         | Propose as Suspicious      |
      | group_delegate          | Propose as Suspicious      |
      | quality_assurance       | Propose as Suspicious      |
      | quality_assurance_local | Proposed as Suspicious     |

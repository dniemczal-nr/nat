#mvn clean verify -Dtags="@CheckCaseStatusChangeAndAllLinkedAlertsToCaseStatusFoUserWithoutPermissionOtherGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3

Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_12
  @AML_CASE_WORKFLOW_ACTION_13
  @CheckCaseStatusChangeAndAllLinkedAlertsToCaseStatusFoUserWithPermission
  Scenario Outline: Checking if user with permissions can change case status depending on the permissions and all linked alerts statuses has changed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Case Name to see Case Details
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "To be Escalated to Case"
    And I open alert in status "To be Escalated to Case"
    And I am getting Alert ID from main content
    And Come back to All Alerts page
    And I am linking Alert to current Case
    And I am checking if Case has appropriate Alert with correct status "Linked" in Current Alerts tab
    And I select key action type: "<key action>" depending on the status "<status>"
    And I enter the comment on Action Comment Section for action "<key action>" on Case Details Page
    And The Case status should be: "<case status after action>"
    Then I am checking if Case has appropriate Alert with correct status "Linked Closed" in Current Alerts tab
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status                     | key action              | case status after action |
     #AML_CASE_WORKFLOW_ACTION_12
      | admin       | Proposed as Suspicious     | Store as Not Suspicious | Stored as Not Suspicious |
      | admin       | Proposed as Not Suspicious | Store as Not Suspicious | Stored as Not Suspicious |
      | aml_officer | Proposed as Suspicious     | Store as Not Suspicious | Stored as Not Suspicious |
      | aml_officer | Proposed as Not Suspicious | Store as Not Suspicious | Stored as Not Suspicious |
     #AML_CASE_WORKFLOW_ACTION_13
      | admin       | Proposed as Suspicious     | Confirm Suspicious      | Confirmed Suspicious     |
      | aml_officer | Proposed as Suspicious     | Confirm Suspicious      | Confirmed Suspicious     |


  @AML_CASE_WORKFLOW_ACTION_12
  @AML_CASE_WORKFLOW_ACTION_13
  @CheckCaseStatusChangeAndAllLinkedAlertsToCaseStatusFoUserWithoutPermissionBusinessGroup
  Scenario Outline: Checking if user without permissions can change case status depending on the permissions and all linked alerts statuses has changed - business group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_12
  @AML_CASE_WORKFLOW_ACTION_13
  @CheckCaseStatusChangeAndAllLinkedAlertsToCaseStatusFoUserWithoutPermissionOtherGroup
  Scenario Outline: Checking if user without permissions can change case status depending on the permissions and all linked alerts statuses has changed - other group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Case Name to see Case Details
    Then I am not able to select key action type: "<key action>"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user                    | status                     | key action              |
    #AML_CASE_WORKFLOW_ACTION_12
      | aml_analyst             | Proposed as Suspicious     | Store as Not Suspicious |
      | aml_analyst             | Proposed as Not Suspicious | Store as Not Suspicious |
      | aml_governance          | Proposed as Suspicious     | Store as Not Suspicious |
      | aml_governance          | Proposed as Not Suspicious | Store as Not Suspicious |
      | reviewer                | Proposed as Suspicious     | Store as Not Suspicious |
      | reviewer                | Proposed as Not Suspicious | Store as Not Suspicious |
      | aml_governance2         | Proposed as Suspicious     | Store as Not Suspicious |
      | aml_governance2         | Proposed as Not Suspicious | Store as Not Suspicious |
      | group_delegate          | Proposed as Suspicious     | Store as Not Suspicious |
      | group_delegate          | Proposed as Not Suspicious | Store as Not Suspicious |
      | quality_assurance       | Proposed as Suspicious     | Store as Not Suspicious |
      | quality_assurance       | Proposed as Not Suspicious | Store as Not Suspicious |
      | quality_assurance_local | Proposed as Suspicious     | Store as Not Suspicious |
      | quality_assurance_local | Proposed as Not Suspicious | Store as Not Suspicious |
    #AML_CASE_WORKFLOW_ACTION_13
      | aml_analyst             | Proposed as Suspicious     | Confirm Suspicious      |
      | aml_governance          | Proposed as Suspicious     | Confirm Suspicious      |
      | reviewer                | Proposed as Suspicious     | Confirm Suspicious      |
      | aml_governance2         | Proposed as Suspicious     | Confirm Suspicious      |
      | group_delegate          | Proposed as Suspicious     | Confirm Suspicious      |
      | quality_assurance       | Proposed as Suspicious     | Confirm Suspicious      |
      | quality_assurance_local | Proposed as Suspicious     | Confirm Suspicious      |
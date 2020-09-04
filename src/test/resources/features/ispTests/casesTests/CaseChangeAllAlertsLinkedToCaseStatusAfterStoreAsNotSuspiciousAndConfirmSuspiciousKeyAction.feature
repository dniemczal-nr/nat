#mvn clean verify -Dtags="@AML_CASE_WORKFLOW_ACTION_12_13_WITHOUT_PERMISSION_OTHER_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3

Feature: Change Case Status - Store as Not Suspicious and Confirm Suspicious KA - Workflow 12 and 13

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_12
  @AML_CASE_WORKFLOW_ACTION_13
  @AML_CASE_WORKFLOW_ACTION_12_13_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can change case status depending on the permissions and all linked alerts statuses has changed
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "To be Escalated to Case" on All Alerts Page
    And I open alert in status "To be Escalated to Case" on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I click back button on Alert Details Page
    And I link Alert to current Case on All Alerts Page
    And I check if Case has appropriate Alert with correct status "Linked" in Current Alerts tab on Case Details Page
    And I click key action type: "<key action>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I assert that Case status is "<case status after action>" on Case Details Page
    Then I check if Case has appropriate Alert with correct status "Linked Closed" in Current Alerts tab on Case Details Page
    And I log out using browser

    Examples:
      | user        | status                     | case status after action | key action              |
     #AML_CASE_WORKFLOW_ACTION_12
      | admin       | Proposed as Suspicious     | Stored as Not Suspicious | Store as Not Suspicious |
      | admin       | Proposed as Not Suspicious | Stored as Not Suspicious | Store as Not Suspicious |
      | aml_officer | Proposed as Suspicious     | Stored as Not Suspicious | Store as Not Suspicious |
      | aml_officer | Proposed as Not Suspicious | Stored as Not Suspicious | Store as Not Suspicious |
#     #AML_CASE_WORKFLOW_ACTION_13
      | admin       | Proposed as Suspicious     | Confirmed Suspicious     | Confirm Suspicious      |
      | aml_officer | Proposed as Suspicious     | Confirmed Suspicious     | Confirm Suspicious      |


  @AML_CASE_WORKFLOW_ACTION_12
  @AML_CASE_WORKFLOW_ACTION_13
  @AML_CASE_WORKFLOW_ACTION_12_13_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can change case status depending on the permissions and all linked alerts statuses has changed - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_12
  @AML_CASE_WORKFLOW_ACTION_13
  @AML_CASE_WORKFLOW_ACTION_12_13_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can change case status depending on the permissions and all linked alerts statuses has changed - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I am not able to select key action type: "<key action>" on Case Details Page
    And I log out using browser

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
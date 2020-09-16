#mvn clean verify -Dtags="@AML_CASE_WORKFLOW_ACTION_14_WITHOUT_PERMISSION_OTHER_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3
@ignore
  
Feature: Change Case Status - Automation Cron Process - Workflow 14

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_14
  @AML_CASE_WORKFLOW_ACTION_14_WITH_PERMISSION
  @ignore
  Scenario Outline: Checking if case can update status after automatic cron action for users with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Store as Not Suspicious" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I am getting Case ID from main content on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" without open Supplementary Attributes Section on All Cases Page
    Then I assert that Case with correct ID is displayed on All Cases Page
    And I log out using browser

    Examples:
      | user        | status                     |
      | admin       | Proposed as Not Suspicious |
      | admin       | Proposed as Suspicious     |
      | aml_officer | Proposed as Not Suspicious |
      | aml_officer | Proposed as Suspicious     |


  @AML_CASE_WORKFLOW_ACTION_14
  @AML_CASE_WORKFLOW_ACTION_14_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if case can update status after automatic cron action for users without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_14
  @AML_CASE_WORKFLOW_ACTION_14_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if case not update status after automatic cron action for users without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I am not able to select key action type: "Store as Not Suspicious" on Case Details Page
    And I log out using browser

    Examples:
      | user                    | status                     |
      | aml_analyst             | Proposed as Suspicious     |
      | aml_analyst             | Proposed as Not Suspicious |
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
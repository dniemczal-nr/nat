#mvn clean verify -Dtags="@AML_CASE_WORKFLOW_ACTION_8_9_WITHOUT_PERMISSION_OTHER_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3

Feature: Change Case Status - Propose As Suspicious or Not Suspicious KA - Workflow 08 and 09

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_8
  @AML_CASE_WORKFLOW_ACTION_9
  @AML_CASE_WORKFLOW_ACTION_8_9_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for Cases in status "Under Investigation" and assignment "<assignment>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "<action type>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "<status>" on Case Details Page
    And I log out using browser

    Examples:
      | user        | action type               | status                     | assignment      |
      #AML_CASE_WORKFLOW_ACTION_8
      | admin       | Propose as Not Suspicious | Proposed as Not Suspicious |                 |
      | aml_officer | Propose as Not Suspicious | Proposed as Not Suspicious |                 |
      | aml_analyst | Propose as Not Suspicious | Proposed as Not Suspicious | ISP AML Analyst |
      #AML_CASE_WORKFLOW_ACTION_9
      | admin       | Propose as Suspicious     | Proposed as Suspicious     |                 |
      | aml_officer | Propose as Suspicious     | Proposed as Suspicious     |                 |
      | aml_analyst | Propose as Suspicious     | Proposed as Suspicious     | ISP AML Analyst |


  @AML_CASE_WORKFLOW_ACTION_8
  @AML_CASE_WORKFLOW_ACTION_9
  @AML_CASE_WORKFLOW_ACTION_8_9_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_8
  @AML_CASE_WORKFLOW_ACTION_9
  @AML_CASE_WORKFLOW_ACTION_8_9_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Propose as Suspicious' and 'Propose as Not Suspicious' Key Actions - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I am not able to select key action type: "<action type>" on Case Details Page
    And I log out using browser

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

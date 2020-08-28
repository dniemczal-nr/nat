#mvn clean verify -Dtags="@AML_CASE_WORKFLOW_ACTION_10_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3

Feature: Change Case Status - Reopen KA - Workflow 10

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_10
  @AML_CASE_WORKFLOW_ACTION_10_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can properly perform 'Reopen' Key Action
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for Cases in status "<status>" and assignment "<assignment>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Reopen" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page
    And I log out using browser

    Examples:
      | user        | status                     | assignment      |
      | admin       | Proposed as Suspicious     |                 |
      | admin       | Proposed as Not Suspicious |                 |
      | aml_officer | Proposed as Suspicious     |                 |
      | aml_officer | Proposed as Not Suspicious |                 |
      | aml_analyst | Proposed as Suspicious     | ISP AML Analyst |
      | aml_analyst | Proposed as Not Suspicious | ISP AML Analyst |


  @AML_CASE_WORKFLOW_ACTION_10
  @AML_CASE_WORKFLOW_ACTION_10_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Reopen' Key Action - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_10
  @AML_CASE_WORKFLOW_ACTION_10_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Reopen' Key Action - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I am not able to select key action type: "Reopen" on Case Details Page
    And I log out using browser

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
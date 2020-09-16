#mvn clean verify -Dtags="@AML_CASE_WORKFLOW_ACTION_15_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3

Feature: Change Case Status - Close KA - Workflow 15

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_15
  @AML_CASE_WORKFLOW_ACTION_15_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can properly perform 'Close' Key Action
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Stored as Not Suspicious" on Case Details Page
    And I log out using browser

    Examples:
      | user              |
      | admin             |
      | quality_assurance |


  @AML_CASE_WORKFLOW_ACTION_15
  @AML_CASE_WORKFLOW_ACTION_15_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Close' Key Action - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_15
  @AML_CASE_WORKFLOW_ACTION_15_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can properly perform 'Close' Key Action - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I am not able to select key action type: "Close" on Case Details Page
    And I log out using browser

    Examples:
      | user                    |
      | aml_governance          |
      | aml_governance2         |
      | group_delegate          |
      | reviewer                |
      | quality_assurance_local |
      | aml_analyst             |
      | aml_officer             |
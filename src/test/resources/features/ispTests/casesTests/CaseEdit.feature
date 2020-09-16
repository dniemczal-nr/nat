#mvn clean verify -Dtags="@AML_CASE_WORKFLOW_ACTION_7_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3

Feature: Edit a Case - Workflow 07

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_7
  @AML_CASE_WORKFLOW_ACTION_7_WITH_PERMISSION
  Scenario Outline: Checking if user with permissions can edit Case
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for Cases in status "<status>" and assignment "<assignment>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I am updating description area with text on Case Details Page
    Then I assert that description area contains text entered during the edition on Case Details Page
    And I log out using browser

    Examples:
      | user        | status                     | assignment      |
      | admin       | Under Investigation        |                 |
      | admin       | Proposed as Not Suspicious |                 |
      | admin       | Proposed as Suspicious     |                 |
      | admin       | Awaiting Information       |                 |
      | aml_analyst | Under Investigation        | ISP AML Analyst |
      | aml_analyst | Proposed as Not Suspicious | ISP AML Analyst |
      | aml_analyst | Proposed as Suspicious     | ISP AML Analyst |
      | aml_analyst | Awaiting Information       | ISP AML Analyst |
      | aml_officer | Under Investigation        |                 |
      | aml_officer | Proposed as Not Suspicious |                 |
      | aml_officer | Proposed as Suspicious     |                 |
      | aml_officer | Awaiting Information       |                 |


  @AML_CASE_WORKFLOW_ACTION_7
  @AML_CASE_WORKFLOW_ACTION_7_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if user without permissions can edit Case - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_7
  @AML_CASE_WORKFLOW_ACTION_7_WITHOUT_PERMISSION_OTHER_GROUP
  Scenario Outline: Checking if user without permissions can edit Case - other group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I select the first not locked Case on All Cases Page
    Then I assert that there is no Update Case Details Button on Case Details Page
    And I log out using browser

    Examples:
      | user                    | status                     |
      | aml_governance          | Under Investigation        |
      | aml_governance          | Proposed as Not Suspicious |
      | aml_governance          | Proposed as Suspicious     |
      | aml_governance          | Awaiting Information       |
      | reviewer                | Under Investigation        |
      | reviewer                | Proposed as Not Suspicious |
      | reviewer                | Proposed as Suspicious     |
      | reviewer                | Awaiting Information       |
      | aml_governance2         | Under Investigation        |
      | aml_governance2         | Proposed as Not Suspicious |
      | aml_governance2         | Proposed as Suspicious     |
      | aml_governance2         | Awaiting Information       |
      | group_delegate          | Under Investigation        |
      | group_delegate          | Proposed as Not Suspicious |
      | group_delegate          | Proposed as Suspicious     |
      | group_delegate          | Awaiting Information       |
      | quality_assurance       | Under Investigation        |
      | quality_assurance       | Proposed as Not Suspicious |
      | quality_assurance       | Proposed as Suspicious     |
      | quality_assurance       | Awaiting Information       |
      | quality_assurance_local | Under Investigation        |
      | quality_assurance_local | Proposed as Not Suspicious |
      | quality_assurance_local | Proposed as Suspicious     |
      | quality_assurance_local | Awaiting Information       |
#mvn clean verify -Dtags="@AML_CASE_WORKFLOW_ACTION_1_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3

Feature: Create a Case - Workflow 01

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_1
  @AML_CASE_WORKFLOW_ACTION_1_WITH_PERMISSION
  Scenario Outline: Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field         | value                     |
      | Name          | BEAST-TEST TC03.001       |
      | Description   | BEAST-TEST TC03.001       |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I see successfully created Case on case Details Page
    And I log out using browser

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |


  @AML_CASE_WORKFLOW_ACTION_1
  @AML_CASE_WORKFLOW_ACTION_1_WITHOUT_PERMISSION
  Scenario Outline: Checking if user can not create case depending on the permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I assert that case cannot be create
    And I log out using browser

    Examples:
      | user                           |
      | aml_governance                 |
      | reviewer                       |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
      | aml_governance2                |
      | group_delegate                 |
      | quality_assurance              |
      | quality_assurance_local        |
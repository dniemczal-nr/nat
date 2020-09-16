#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_02_WITHOUT_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Create an Alert - Workflow 02

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_02
  @AML_ALERT_WORKFLOW_ACTION_02_WITH_PERMISSION
  Scenario Outline: Check if specified user is allowed to create an alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I choose group: "Officer", fill description: "An alert description" and score: "1"
    And I see successfully created or assigned Manual Alert with alert ID, status: "Assigned" and description on Manual Alert Details screen
    And I log out using browser

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |

  @AML_ALERT_WORKFLOW_ACTION_02
  @AML_ALERT_WORKFLOW_ACTION_02_WITHOUT_PERMISSION
  Scenario Outline: Check if specified user is not allowed to create an alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I "am not" able to create a manual alert on the home page
    And I log out using browser

    Examples:
      | user                         |
      | aml_governance               |
      | reviewer                     |
      | aml_governance2              |
      | group_delegate               |
      | quality_assurance            |
      | it_administrator_monitoring  |
      | it_administrator_dispositive |
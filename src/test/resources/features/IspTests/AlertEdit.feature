#mvn clean verify -Dtags="@EditAlertForUserWithoutPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3
@ignore

Feature: Edit an Alert - Workflow 03

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_03
    @AML_ALERT_WORKFLOW_ACTION_03_WITH_PERMISSION
  Scenario Outline: Check if specified user is allowed to Edit an alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    And I "am" able to edit an alert on All Alerts screen

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |

  @AML_ALERT_WORKFLOW_ACTION_03
    @AML_ALERT_WORKFLOW_ACTION_03_WITH_PERMISSION
  Scenario Outline: Check if specified user is not allowed to Edit an alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    And I "am not" able to edit an alert on All Alerts screen

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
      | aml_governance                 |
      | reviewer                       |
      | aml_governance2                |
      | group_delegate                 |
      | quality_assurance              |
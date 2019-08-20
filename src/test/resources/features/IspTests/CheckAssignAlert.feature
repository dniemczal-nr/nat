#mvn clean verify -Dtags="@AssignToMeAlertForUserWithoutPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@NetRevealIspAlertsAssign

Feature: Assign an Alert - Workflow QA.

  Background:
    Given I open NetReveal Environment

  @AssignToMeAlertForUserWithPermission
  Scenario Outline: Check if specified user is allowed to Assign an alert to himself
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "New"
    And I assign one of alerts to me on All Alerts screen
    And I see successfully created or assigned Manual Alert with alert ID, status and description
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user  |
      | admin |
      | aml_analyst |
      | aml_officer |

  @AssignToMeAlertForUserWithoutPermission
  Scenario Outline: Check if specified user is not allowed to Assign an alert to himself
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "New"
    And I am not able to assign one of alerts to me on All Alerts screen
    And I am on Main Menu
    Then I am logging out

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
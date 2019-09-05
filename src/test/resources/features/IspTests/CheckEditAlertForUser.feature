#mvn clean verify -Dtags="@EditAlertForUserWithoutPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@NetRevealIspAlertsEdit

Feature: Edit an Alert - Workflow QA.

  Background:
    Given I open NetReveal Environment

  @EditAlertForUserWithPermission
  Scenario Outline: Check if specified user is allowed to Edit an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    And I "am" able to edit an alert on All Alerts screen
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |

  @EditAlertForUserWithoutPermission
  Scenario Outline: Check if specified user is not allowed to Edit an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    And I "am not" able to edit an alert on All Alerts screen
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
#mvn clean verify -Dtags="@NetRevealIsp" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@NetRevealIspAlerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@EditAlertForUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@EditAlertForUserWithoutPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts

Feature: Edit an Alert - Workflow QA.

  Background:
    Given I open NetReveal Environment

  @EditAlertForUserWithPermission
  Scenario Outline: Check if specified user is allowed to Edit an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    And I open alert in status "<status>"
    And I open Alert Management tab on the Alert details screen
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status   |
      | admin       | Assigned |
      | aml_analyst | Assigned |
      | aml_officer | Assigned |

  @EditAlertForUserWithoutPermission
  Scenario Outline: Check if specified user is not allowed to Edit an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching default alerts
    And I am not able to edit an alert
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

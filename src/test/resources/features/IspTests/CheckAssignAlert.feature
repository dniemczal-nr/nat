#mvn clean verify -Dtags="@NetRevealIsp" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@NetRevealIspAlerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@AssignToMeAlertForUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@AssignToMeAlertForUserWithoutPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts

Feature: Assign an Alert - Workflow QA.

  Background:
    Given I open NetReveal Environment

  @AssignToMeAlertForUserWithPermission
  Scenario Outline: Check if specified user is allowed to Assign an alert to himself
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "<status>"
    And I assign one of alerts to me
    And I see successfully created or assigned Manual Alert with alert ID, status and description
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status |
      | admin       | New    |
      | aml_analyst | New    |
      | aml_officer | New    |

  @AssignToMeAlertForUserWithoutPermission
  Scenario Outline: Check if specified user is not allowed to Assign an alert to himself
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "<status>"
    And I am not able to assign one of alerts to me
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user                           | status |
      | relationship_manager           | New    |
      | assistant_relationship_manager | New    |
      | general_manager                | New    |
      | aml_governance                 | New    |
      | reviewer                       | New    |
      | aml_governance2                | New    |
      | group_delegate                 | New    |
      | quality_assurance              | New    |
#mvn clean verify -Dtags="@AllAlertsScreen" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetrevaelIsp
@NetRevealIspAlerts
@AllAlertsScreen

Feature: Checking if it is possible to search based on main alert attributes using All Alerts search screens.

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "aml_analyst"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"

  Scenario Outline: A test for NetReveal at least two alerts of selected type visible for user
    When I am providing and submitting a search criteria on All Alerts:
      | field                  | value           |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) |                 |
      | Active/Inactive        |                 |
      | Status                 |                 |
      | Alert Reason           | <Alert Reason>  |
    Then I see at least: "2" rows in All Alerts section
    And I double-check if Customer Risk Rate column can be added to all alerts
    #And I double-check if Description column can be added to all alerts
    Examples:
      | Type/Sub-Type | Alert Source | Alert Reason     |
      | AML           | MANUAL       | Money Laundering |

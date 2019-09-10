#mvn clean verify -Dtags="@AllAlertsScreen" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetrevealIsp
@NetRevealIspAlerts
@AllAlertsScreen
@MP

Feature: Checking if it is possible to search based on main alert attributes using All Alerts search screens.

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "aml_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximize Search My Alerts section

  @AlertReason
  Scenario Outline: A test for NetReveal at least two alerts of selected type visible for user
    When I am providing and submitting a search criteria on My Alerts:
      | field         | value      |
      | Type/Sub-Type | AML        |
      | Date From     | 06/12/2009 |
     # | Alert Reason    | Money Laundering | waiting for FSXX3690-142 to be fixed
 #   Then I see at least: "2" rows in My Alerts section
    Then I add the "<column>" column to the result section on all alerts
    Examples:
      | column               |
      | Customer Risk Rate   |
      | Branch               |
      | Relationship Manager |
      | Case Status          |
      | Case Reason          |
      | PEP                  |
      | RCA                  |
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
    And I open menu item: "Group Work->All Alerts"

  @AlertReason
  Scenario Outline: A test for NetReveal at least two alerts of selected type visible for user
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value            |
      | Type/Sub-Type   | AML              |
      | Alert Source    | SM               |
      | Date From       | 06/12/2009       |
      | Active/Inactive |                  |
      | Status          |                  |
      | Alert Reason    | Money Laundering |
    Then I see at least: "2" rows in All Alerts section
    And I add the "<column>" column to the result section on all alerts
    And I dynamically filter based on All Alerts:
      | field                | value                  |
      | Customer Risk Rate   | High                   |
      | Branch               |                        |
      | Relationship Manager |                        |
      | Case Status          | Under Investigation    |
      | Case Reason          | Irrelevant Regroupment |
      | PEP                  |                        |
      | RCA                  |                        |
    Examples:
      | column               |
      | Customer Risk Rate   |
      | Branch               |
      | Relationship Manager |
      | Case Status          |
      | Case Reason          |
      | PEP                  |
      | RCA                  |

  @ColumnsOnResultSection
  Scenario Outline: A test for NetReveal to test adding new columns to result section
    When I am providing and submitting a search criteria on All Alerts:
      | field                  | value  |
      | Type/Sub-Type          | AML    |
      | Alert Source           | MANUAL |
      | Created Between (From) |        |
      | Active/Inactive        |        |
      | Status                 |        |
    Then I see at least: "2" rows in All Alerts section
    And I double-check if the "<column>" column can be added and deleted from all alerts
    Examples:
      | column               |
      | Customer Risk Rate   |
      | Branch               |
      | Relationship Manager |
      | Case Status          |
      | Case Reason          |
      | PEP                  |
      | RCA                  |
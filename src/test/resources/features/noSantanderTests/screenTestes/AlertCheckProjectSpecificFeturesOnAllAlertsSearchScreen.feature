#mvn clean verify -Dcucumber.filter.tags="@SCREEN_4_1_ALL_ALERTS_ADDING_COLUMN_TO_SORT" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@AllAlertsScreen
@Ignore

Feature: Search based on main alert attributes using All Alerts search page - Screen 4.1

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "aml_analyst" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"

  @SCREEN_4_1_ALL_ALERTS
  @SCREEN_4_1_ALL_ALERTS_SUB_SEARCHER_FILTRATION_AND_SORTING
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
    When I add the "<column>" column to the result section on all alerts
    Then I dynamically filter based on All Alerts:
      | field    | value    |
      | <column> | <value2> |

    Examples:
      | column               | value2              |
      | Case Reason          | Doubt               |
      | Customer Risk Rate   | High                |
      | Case Status          | Under Investigation |
      | Branch               |                     |
      | Relationship Manager |                     |
      | PEP                  |                     |
      | RCA                  |                     |


  @SCREEN_4_1_ALL_ALERTS
  @SCREEN_4_1_ALL_ALERTS_ADDING_COLUMN_TO_SORT
  Scenario Outline: A test for NetReveal to test adding new columns to result section
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Type/Sub-Type   | AML        |
      | Alert Source    | MANUAL     |
      | Date From       | 06/12/2009 |
      | Active/Inactive |            |
      | Status          |            |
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
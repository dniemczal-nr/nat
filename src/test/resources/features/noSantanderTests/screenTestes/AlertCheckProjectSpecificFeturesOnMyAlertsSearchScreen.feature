#mvn clean verify -Dcucumber.filter.tags="@SCREEN_4_2_MY_ALERTS_SUB_SEARCHER_FILTRATION_AND_SORTING" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@MyAlertsScreen
@ignore

Feature: Search based on main alert attributes using My Alerts search page - Screen 4.2

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "aml_analyst" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximize Search My Alerts section

  @SCREEN_4_2_MY_ALERTS
  @SCREEN_4_2_MY_ALERTS_SUB_SEARCHER_FILTRATION_AND_SORTING
  Scenario Outline: A test for NetReveal at least two alerts of selected type visible for user
    When I make sure that Search My Alerts section is maximized
    And I am providing and submitting a search criteria on My Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Date From     | 06/12/2009                |
      | Alert Reason  | Money Laundering          |
    Then I see at least: "2" rows in My Alerts section
    When I add the "<column>" column to the result section on my alerts
    Then I dynamically filter based on My Alerts:
      | field    | value    |
      | <column> | <value2> |

    Examples:
      | column               | value2              |
      | Case Reason          | Doubt               |
#      | Customer Risk Rate   | High                |
#      | Case Status          | Under Investigation |
#      | Branch               |                     |
#      | Relationship Manager |                     |
#      | PEP                  |                     |
#      | RCA                  |                     |

  @SCREEN_4_2_MY_ALERTS
  @SCREEN_4_2_MY_ALERTS_ADDING_COLUMN_TO_SORT
  Scenario Outline: A test for NetReveal to test adding new columns to result section
    When I am providing and submitting a search criteria on My Alerts:
      | field           | value  |
      | Type/Sub-Type   | AML    |
      | Alert Source    | MANUAL |
      | Date From       |        |
      | Active/Inactive |        |
      | Status          |        |
    Then I see at least: "2" rows in My Alerts section
    And I double-check if the "<column>" column can be added and deleted from my alerts
    Examples:
      | column               |
      | Customer Risk Rate   |
      | Branch               |
      | Relationship Manager |
      | Case Status          |
      | Case Reason          |
      | PEP                  |
      | RCA                  |
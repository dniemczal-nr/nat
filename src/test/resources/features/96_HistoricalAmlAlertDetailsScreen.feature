#mvn clean verify -Dtags="@96" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@96
@NetReveal
@AML
@HistoricalAmlAlertDetailsScreen
@HistoricalAlert

Feature: 96 Historical AML Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @96-1
  @Screens
  @Positive
  @Functional
  @P3
  @EBE000320-3028
  @Sanity
  @Sanity96-1
  Scenario: 96-1 Verify that clicking on the Alert ID value on the Historical AML Alert Entities screen (Entities - Related Alerts) leads to the Historical AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20160105001723 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Alert Details screen
    And I open the "Entities - Related Alerts" tab on the Historical AML Alert Entities screen
    And I copy the first "Alert ID" value from the results table on the Historical AML Alert Entities screen
    And I click on the first "Alert ID" value in the results table on the Historical AML Alert Entities screen
    Then I assert that the Historical AML Alert Details screen is displayed
    And I assert that the "Alert ID" value is correct on the Historical AML Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @96-2
  @Screens
  @Positive
  @Functional
  @P3
  @EBE000320-3028
  Scenario: 96-2 Verify that clicking on the Alert ID value on the Historical AML Case Entities (Entities - Alerts) screen leads to the Historical AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value      |
      | Case Identifier | C170501391 |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Case Details screen
    And I open the "Entities - Alerts" tab on the Historical AML Case Entities screen
    And I copy the first "Alert ID" value from the results table on the Historical AML Case Entities screen
    And I click on the first "Alert ID" value in the results table on the Historical AML Case Entities screen
    Then I assert that the Historical AML Alert Details screen is displayed
    And I assert that the "Alert ID" value is correct on the Historical AML Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @96-3
  @Screens
  @Positive
  @Functional
  @P3
  @EBE000320-3028
  Scenario: 96-3 Verify that clicking on the Alert ID value on the Historical AML Case Entities screen (Entities - Related Alerts) leads to the Historical AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value      |
      | Case Identifier | C170501391 |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Case Details screen
    And I open the "Entities - Related Alerts" tab on the Historical AML Case Entities screen
    And I copy the first "Alert ID" value from the results table on the Historical AML Case Entities screen
    And I click on the first "Alert ID" value in the results table on the Historical AML Case Entities screen
    Then I assert that the Historical AML Alert Details screen is displayed
    And I assert that the "Alert ID" value is correct on the Historical AML Alert Details screen
    And I am on Main Menu
    And I log out

  @96-4
  @ignore
  @P3
  @Functional
  @Positive
  @Screens
  Scenario Outline: 96-4 Verify that clicking on the Alert ID value in the Historical AML Alerts table on the <Alert Source> AML Alert Details screen leads to the Historical AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field    | value      |
      | Alert ID | <Alert ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    When I copy the first "Alert Identifier" value from the Historical AML Alerts table on the AML Alert Details screen
    And I click on the first "Alert Identifier" value in the Historical AML Alerts table on the AML Alert Details screen
    Then I assert that the Historical AML Alert Details screen is displayed
    And I assert that the "Alert Identifier" value is correct on the Historical AML Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-3010
    Examples:
      | Alert ID       | Alert Source | Screen ID                     |
      | A2021021922340 | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | A2102022363    | MANUAL       | AML__iAlertDetails_Manual_v32 |

  @96-5
  @ignore
  @Functional
  @Positive
  @BasePlat
  @Screens
  @Permissions
  Scenario Outline: 96-5 Verify that the "<User>" user can access the Historical AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value |
      | Alert ID | %1%   |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    Then I assert that the Historical AML Alert Details screen is displayed
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |
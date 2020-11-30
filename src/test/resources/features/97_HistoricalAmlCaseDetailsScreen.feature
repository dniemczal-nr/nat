#mvn clean verify -Dtags="@97" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@97
@HistoricalAmlCaseDetailsScreen
@AML
@HistoricalCase

Feature: 97 Historical AML Case Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @97-1
  @Screens
  @Positive
  @Functional
  @NetReveal
  @P3
  @EBE000320-3028
  Scenario: 97-1 Verify that clicking on the Case Name value on the Historical AML Alert Details screen leads to the Historical AML Case Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20160105001723 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I copy the "Case Name" value from the Alert Details section on the Historical AML Alert Details screen
    And I click on the "Case Name" value in the Alert Details section on the Historical AML Alert Details screen
    Then I assert that the Historical AML Case Details screen is displayed
    And I assert that the "Case Name" value is correct on the Historical AML Case Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @97-2
  @Screens
  @Positive
  @Functional
  @NetReveal
  @P3
  @EBE000320-3028
  Scenario: 97-2 Verify that clicking on the Case Name value on the Historical AML Alert Entities screen (Entities - Related Alerts) leads to the Historical AML Case Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20160105001723 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Alert Details screen
    And I open the "Entities - Related Alerts" tab on the Historical AML Alert Entities screen
    And I copy the first "Case Name" value from the results table on the Historical AML Alert Entities screen
    And I click on the first "Case Name" value in the results table on the Historical AML Alert Entities screen
    Then I assert that the Historical AML Case Details screen is displayed
    And I assert that the "Case Name" value is correct on the Historical AML Case Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @97-3
  @Screens
  @Positive
  @Functional
  @NetReveal
  @P3
  @EBE000320-3028
  Scenario: 97-3 Verify that clicking on the Case Name value on the Historical AML Case Entities screen (Entities - Related Alerts) leads to the Historical AML Case Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value      |
      | Case Identifier | C160301259 |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Case Details screen
    And I open the "Entities - Related Alerts" tab on the Historical AML Case Entities screen
    And I copy the first "Case Name" value from the results table on the Historical AML Case Entities screen
    And I click on the first "Case Name" value in the results table on the Historical AML Case Entities screen
    Then I assert that the Historical AML Case Details screen is displayed
    And I assert that the "Case Name" value is correct on the Historical AML Case Details screen
    And I am on Main Menu
    And I log out
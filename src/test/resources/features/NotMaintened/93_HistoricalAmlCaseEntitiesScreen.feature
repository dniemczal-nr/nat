#mvn clean verify -Dtags="@93" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# do not work
@93
@NetReveal
@HistoricalAmlCaseEntitiesScreen
@AML
@HistoricalCase

Feature: 93 Historical AML Case Entities Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @93-1
  @Screens
  @Positive
  @Functional
  @P3
  @EBE000320-3034
  Scenario: 93-1 Verify that only required columns are present in the Related Alerts table on the Historical AML Case Entities screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value      |
      | Case Identifier | C160301259 |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Case Details screen
    And I open the "Entities - Related Alerts" tab on the Historical AML Case Entities screen
    Then I assert that only the following columns are present in the alerts table on the Historical AML Case Entities screen:
      | Alert Identifier   |
      | Type/Sub Type      |
      | Description        |
      | Age in Days        |
      | Assigned To        |
      | Main Customer      |
      | Case Name          |
      | Status             |
      | Original Score     |
      | Standardized Score |
      | Interrogator Score |
      | Organization Unit  |
      | Confidence         |
    And I am on Main Menu
    And I log out

  @ignore
  @93-2
  @Screens
  @Positive
  @Functional
  @P3
  @EBE000320-3077
  Scenario: 93-2 Verify that a transaction identifier is visible in the Transaction ID column in the Entities - Transactions section on the Historical AML Case Entities screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value      |
      | Case Identifier | C170501391 |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Case Details screen
    And I open the "Entities - Transactions" tab on the Historical AML Case Entities screen
    Then I assert that the "Transaction ID" value is present in the results table on the Historical AML Case Entities screen
    And I am on Main Menu
    And I log out

  @93-3
  @ignore
  @Functional
  @Positive
  @BasePlat
  @Screens
  @Permissions
  Scenario Outline: 93-3 Verify that the "<User>" user can access the Historical AML Case Entities screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value |
      | Case Identifier | %1%   |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Case Details screen
    Then I assert that the title of the page contains: "Entities for Historical Case"
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |
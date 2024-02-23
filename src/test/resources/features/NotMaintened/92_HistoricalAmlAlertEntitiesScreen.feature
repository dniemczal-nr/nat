#mvn clean verify -Dtags="@92" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# do not work
@92
@NetReveal
@HistoricalAmlAlertEntitiesScreen
@AML
@HistoricalAlert

Feature: 92 Historical AML Alert Entities Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @92-1
  @Screens
  @Positive
  @Functional
  @P3
  @EBE000320-3034
  Scenario: 92-1 Verify that only required columns are present in the Related Alerts table on the Historical AML Alert Entities screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value |
      | Alert ID | 13479 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Alert Details screen
    And I open the "Entities - Related Alerts" tab on the Historical AML Alert Entities screen
    Then I assert that only the following columns are present in the alerts table on the Historical AML Alert Entities screen:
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

  @92-2
  @ignore
  @Functional
  @Positive
  @BasePlat
  @Screens
  @Permissions
  Scenario Outline: 92-2 Verify that the "<User>" user can access the Historical AML Alert Entities screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value |
      | Alert ID | %1%   |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Alert Details screen
    Then I assert that the title of the page contains: "Entities for Historical Alert"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |
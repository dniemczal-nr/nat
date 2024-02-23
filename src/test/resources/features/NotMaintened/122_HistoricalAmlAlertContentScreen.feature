#mvn clean verify -Dtags="@122" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# do not work
@122
@NetReveal
@HistoricalAmlAlertContentScreen
@AML
@HistoricalAlert

Feature: 122 Historical AML Alert Content Screen

  Background:
    Given I open NetReveal Environment

  @122-1
  @ignore
  @Functional
  @Positive
  @BasePlat
  @Screens
  @Permissions
  Scenario Outline: 122-1 Verify that the "<User>" user can access the Historical AML Alert Content screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value |
      | Alert ID | %1%   |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Content" screen from the Historical AML Alert Details screen
    Then I assert that the title of the page contains: "Content for Historical Alert"
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |
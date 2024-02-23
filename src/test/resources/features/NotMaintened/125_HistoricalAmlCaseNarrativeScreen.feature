#mvn clean verify -Dtags="@125" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# do not work
@125
@NetReveal
@HistoricalAmlCaseNarrativeScreen
@AML
@HistoricalCase

Feature: 125 Historical AML Case Narrative Screen

  Background:
    Given I open NetReveal Environment

  @125-1
  @ignore
  @Functional
  @Positive
  @BasePlat
  @Screens
  @Permissions
  Scenario Outline: 125-1 Verify that the "<User>" user can access the Historical AML Case Narrative screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value |
      | Case Identifier | %1%   |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Narrative" screen from the Historical AML Case Details screen
    Then I assert that the title of the page contains: "Narrative for Historical Case"
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |
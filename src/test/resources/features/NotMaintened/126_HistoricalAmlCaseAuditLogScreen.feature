#mvn clean verify -Dtags="@126" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# do not work
@126
@NetReveal
@HistoricalAmlCaseAuditLogScreen
@AML
@HistoricalCase

Feature: 126 Historical AML Case Audit Log Screen

  Background:
    Given I open NetReveal Environment

  @126-1
  @ignore
  @Functional
  @Positive
  @BasePlat
  @Screens
  @Permissions
  Scenario Outline: 126-1 Verify that the "<User>" user can access the Historical AML Case Audit Log screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value |
      | Case Identifier | %1%   |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Audit Log" screen from the Historical AML Case Details screen
    Then I assert that the title of the page contains: "Audit Log for Historical Case"
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |
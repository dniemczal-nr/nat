#mvn clean verify -Dtags="@100" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@100
@NetReveal
@HistoricalAccountSummaryScreen

Feature: 100 Historical Account Summary Screen

  Background:
    Given I open NetReveal Environment

  @ignore
    @100-1
    @Screens
    @Positive
    @Functional
    @P3
    @EBE000320-3028
  Scenario Outline: 100-1 Verify that clicking on the <Value> value on the Historical AML Alert Details screen leads to the Historical Account Summary screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20160105001723 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I copy the "<Value>" value from the Alert Details section on the Historical AML Alert Details screen
    And I click on the "<Value>" value in the Alert Details section on the Historical AML Alert Details screen
    Then I assert that the Historical Account Summary screen is displayed
    And I assert that the "<Value>" value is correct on the Historical Account Summary screen
    And I am on Main Menu
    And I log out

    Examples:
      | Value        |
      | Account ID   |
      | Account Name |

  @ignore
    @100-2
    @Screens
    @Positive
    @Functional
    @P3
    @EBE000320-3028
  Scenario Outline: 100-2 Verify that clicking on the <Value> value on the Historical AML Alert Entities screen (Entities - Accounts) leads to the Historical Account Summary screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20160105001723 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Alert Details screen
    And I open the "Entities - Accounts" tab on the Historical AML Alert Entities screen
    And I copy the first "<Value>" value from the results table on the Historical AML Alert Entities screen
    And I click on the first "<Value>" value in the results table on the Historical AML Alert Entities screen
    Then I assert that the Historical Account Summary screen is displayed
    And I assert that the "<Value>" value is correct on the Historical Account Summary screen
    And I am on Main Menu
    And I log out

    Examples:
      | Value        |
      | Account ID   |
      | Account Name |

  @ignore
    @100-3
    @Screens
    @Positive
    @Functional
    @P3
    @EBE000320-3028
  Scenario Outline: 100-3 Verify that clicking on the <Value> value on the Historical AML Case Entities screen (Entities - Accounts) leads to the Historical Account Summary screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value      |
      | Case Identifier | C170501391 |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Case Details screen
    And I open the "Entities - Accounts" tab on the Historical AML Case Entities screen
    And I copy the first "<Value>" value from the results table on the Historical AML Case Entities screen
    And I click on the first "<Value>" value in the results table on the Historical AML Case Entities screen
    Then I assert that the Historical Account Summary screen is displayed
    And I assert that the "<Value>" value is correct on the Historical Account Summary screen
    And I am on Main Menu
    And I log out

    Examples:
      | Value        |
      | Account ID   |
      | Account Name |

  @100-4
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 100-4 Verify that the "<User>" user can access the Historical Account Summary screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value      |
      | Alert ID | <Alert ID> |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I click on the "Account ID" value in the Alert Details section on the Historical AML Alert Details screen
    Then I assert that the Historical Account Summary screen is displayed
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Alert ID        |
      | AML Read-Only Nordea Bank group | A20160105001723 |
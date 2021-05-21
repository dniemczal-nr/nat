#mvn clean verify -Dtags="@99" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@99
@NetReveal
@HistoricalCorporateCustomerSummaryScreen

Feature: 99 Historical Corporate Customer Summary Screen

  Background:
    Given I open NetReveal Environment

  @ignore
    @99-1
    @Screens
    @Positive
    @Functional
    @P3
    @EBE000320-3028
  Scenario Outline: 99-1 Verify that clicking on the <Value> value on the Historical AML Alert Details screen leads to the Historical Corporate Customer Summary screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20160104001545 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I copy the "<Value>" value from the Alert Details section on the Historical AML Alert Details screen
    And I click on the "<Value>" value in the Alert Details section on the Historical AML Alert Details screen
    Then I assert that the Historical Corporate Customer Summary screen is displayed
    And I assert that the "<Value>" value is correct on the Historical Corporate Customer Summary screen
    And I am on Main Menu
    And I log out

    Examples:
      | Value         |
      | Customer ID   |
      | Customer Name |

  @ignore
    @99-2
    @Screens
    @Positive
    @Functional
    @P3
    @EBE000320-3028
  Scenario Outline: 99-2 Verify that clicking on the <Value> value on the Historical AML Alert Subjects screen (Subjects - Associated Customers) leads to the Historical Corporate Customer Summary screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20160104001545 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Subjects" screen from the Historical AML Alert Details screen
    And I open the "Subjects - Associated Customers" tab on the Historical AML Alert Subjects screen
    And I copy the first "<Value>" value from the customers table on the Historical AML Alert Subjects screen
    And I click on the first "<Value>" value in the customers table on the Historical AML Alert Subjects screen
    Then I assert that the Historical Corporate Customer Summary screen is displayed
    And I assert that the "<Value>" value is correct on the Historical Corporate Customer Summary screen
    And I am on Main Menu
    And I log out

    Examples:
      | Value         |
      | Customer ID   |
      | Customer Name |

  @ignore
    @99-3
    @Screens
    @Positive
    @Functional
    @P3
    @EBE000320-3028
  Scenario Outline: 99-3 Verify that clicking on the <Value> value on the Historical AML Case Subjects screen (Subjects - Associated Customers) leads to the Historical Corporate Customer Summary screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value      |
      | Case Identifier | C170501391 |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Subjects" screen from the Historical AML Case Details screen
    And I open the "Subjects - Associated Customers" tab on the Historical AML Case Subjects screen
    And I copy the first "<Value>" value from the customers table on the Historical AML Case Subjects screen
    And I click on the first "<Value>" value in the customers table on the Historical AML Case Subjects screen
    Then I assert that the Historical Corporate Customer Summary screen is displayed
    And I assert that the "<Value>" value is correct on the Historical Corporate Customer Summary screen
    And I am on Main Menu
    And I log out

    Examples:
      | Value         |
      | Customer ID   |
      | Customer Name |

  @ignore
  @99-4
  @Screens
  @Positive
  @Functional
  @P3
  @EBE000320-3028
  Scenario: 99-4 Verify that clicking on the Main Customer value on the Historical AML Alert Entities screen (Entities - Related Alerts) leads to the Historical Corporate Customer Summary screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20160104001545 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Alert Details screen
    And I open the "Entities - Related Alerts" tab on the Historical AML Alert Entities screen
    And I copy the first "Main Customer" value from the results table on the Historical AML Alert Entities screen
    And I click on the first "Main Customer" value in the results table on the Historical AML Alert Entities screen
    Then I assert that the Historical Corporate Customer Summary screen is displayed
    And I assert that the "Customer Name" value is correct on the Historical Corporate Customer Summary screen
    And I am on Main Menu
    And I log out

  @ignore
    @99-5
    @Screens
    @Positive
    @Functional
    @P3
    @EBE000320-3028
  Scenario Outline: 99-5 Verify that clicking on the <Value> value on the Historical AML Case Entities screen (<Tab>) leads to the Historical Corporate Customer Summary screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field           | value      |
      | Case Identifier | C170501391 |
    And I click on the first "Case Name" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Entities" screen from the Historical AML Case Details screen
    And I open the "<Tab>" tab on the Historical AML Case Entities screen
    And I copy the first "<Value>" value from the results table on the Historical AML Case Entities screen
    And I click on the first "<Value>" value in the results table on the Historical AML Case Entities screen
    Then I assert that the Historical Corporate Customer Summary screen is displayed
    And I assert that the "Customer Name" value is correct on the Historical Corporate Customer Summary screen
    And I am on Main Menu
    And I log out

    Examples:
      | Value              | Tab                       |
      | Main Customer      | Entities - Related Alerts |
      | Customer Name      | Entities - Alerts         |
      | Main Customer Name | Entities - Accounts       |

  @99-6
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 99-6 Verify that the "<User>" user can access the Historical Corporate Customer Summary screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value      |
      | Alert ID | <Alert ID> |
    And I click on the first "Customer Name" value in the alerts table on the All Historical AML Alerts screen
    Then I assert that the Historical Corporate Customer Summary screen is displayed
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Alert ID        |
      | AML Read-Only Nordea Bank group | A20160104001545 |
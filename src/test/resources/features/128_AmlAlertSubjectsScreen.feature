#mvn clean verify -Dtags="@128" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@128
@NetReveal
@AmlAlertSubjectsScreen
@AML

Feature: 128 AML Alert Subjects Screen

  Background:
    Given I open NetReveal Environment

  @128-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 128-1 Verify that the "<User>" user can access the AML Alert Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Subjects"
    Then I assert that screen ID of the page contains: "EIM_Alert_AssociatedCustomers"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @128-2
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 128-2 Verify that the "<User>" user can access the "<Tab>" tab on the AML Alert Subjects screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Subjects"
    Then I assert that screen ID of the page contains: "EIM_Alert_AssociatedCustomers"
    When I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab                      |
      | AML Read-Only Nordea Bank group | Customers                |
      | AML Read-Only Nordea Bank group | Employees                |
      | AML Read-Only Nordea Bank group | Other Associated Parties |
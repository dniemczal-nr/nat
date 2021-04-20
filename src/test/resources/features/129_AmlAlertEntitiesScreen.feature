#mvn clean verify -Dtags="@129" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@129
@NetReveal
@AmlAlertEntitiesScreen
@AML

Feature: 129 AML Alert Entities Screen

  Background:
    Given I open NetReveal Environment

  @129-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 129-1 Verify that the "<User>" user can access the AML Alert Entities screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Entities"
    Then I assert that screen ID of the page contains: "EIM_Alert_Entities"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @129-2
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 129-2 Verify that the "<User>" user can access the "<Tab>" tab on the AML Alert Entities screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Entities"
    Then I assert that screen ID of the page contains: "EIM_Alert_Entities"
    When I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            |
      | AML Read-Only Nordea Bank group | Related Alerts |
      | AML Read-Only Nordea Bank group | Related Cases  |
      | AML Read-Only Nordea Bank group | Accounts       |
      | AML Read-Only Nordea Bank group | Cards          |
      | AML Read-Only Nordea Bank group | Transactions   |
      | AML Read-Only Nordea Bank group | Events         |
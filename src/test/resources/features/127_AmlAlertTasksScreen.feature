#mvn clean verify -Dtags="@127" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@127
@NetReveal
@AmlAlertTasksScreen
@AML

Feature: 127 AML Alert Tasks Screen

  Background:
    Given I open NetReveal Environment

  @127-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 127-1 Verify that the "<User>" user can access the AML Alert Tasks screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Tasks"
    Then I assert that screen ID of the page contains: "EIM_Alert_Tasks"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |
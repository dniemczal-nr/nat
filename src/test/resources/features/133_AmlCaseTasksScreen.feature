#mvn clean verify -Dtags="@133" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@133
@NetReveal
@AmlCaseTasksScreen
@AML

Feature: 133 AML Case Tasks Screen

  Background:
    Given I open NetReveal Environment

  @133-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 133-1 Verify that the "<User>" user can access the AML Case Tasks screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Tasks"
    Then I assert that screen ID of the page contains: "EIM_Case_Tasks"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @133-2
    @ignore
    @Functional
    @Negative
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 133-2 Verify that the "<User>" user cannot see the "<Action>" action button on the AML Case Tasks screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Tasks"
    Then I assert that I cannot see the "<Action>" action button on the AML Case Tasks screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Action        |
      | AML Read-Only Nordea Bank group | New Task      |
      | AML Read-Only Nordea Bank group | Mark as Done  |
      | AML Read-Only Nordea Bank group | Mark as To Do |
      | AML Read-Only Nordea Bank group | Delete        |
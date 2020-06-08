#mvn clean verify -Dtags="@MenuItemsAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NoWLM
#@MainMenu
@NetReveal
@NetRevealAxa
@NetRevealSanity
@P1
@MenuItemsAccesss
@UserRolesAccess
@WlmCoeAnalyst
@AXAGC-991

Feature: NetReveal User Roles Access test - WLM CoE Alert Analyst

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - WLM CoE Alert Analyst
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I assert that menu items are:
      | menuItem                                                                  | status      |
      | My Work->Home                                                             | visible     |
      | My Work->My Alerts->My Active Alerts                                      | visible     |
      | My Work->Get Next Alert                                                   | visible     |
      | My Work->My Tasks->Daily View                                             | visible     |
      | My Work->My Tasks->Weekly View                                            | visible     |
      | My Work->My Tasks->Overdue                                                | visible     |
      | My Work->My Delegated Tasks->Daily View                                   | visible     |
      | My Work->My Delegated Tasks->Weekly View                                  | visible     |
      | My Work->My Delegated Tasks->Overdue                                      | visible     |
      | My Work->My Notifications->Inbox                                          | visible     |
      | My Work->My Notifications->Sent Items                                     | visible     |
      | Back Office->Subjects->Customers                                          | visible     |
      | Back Office->Subjects->Associated Parties                                 | visible     |
      | Watchlist Manager->Ad hoc Lookup                                          | visible     |
      | Performance procedures->Session info (XML)                                | visible     |
    And I log out

  @TestCaseId:TESTAUTOAI-507
  @AXAGC-1375
  Scenario: Test to check if reported issues for CoE Analyst are fixed
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the screen ID of the page contains: "AXAGC_InvestigatorHomePage"
    And I assert that there is no error message on Common NetReveal page
    And I assert that following tabs are not present on Home page:
      | My Open Cases |
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    And I assert that there is no error message on Common NetReveal page
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    Then I assert that the screen ID of the page contains: "Lookup"
    And I assert that there is no error message on Common NetReveal page
    Then I am on Main Menu
    And I log out
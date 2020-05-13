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
@AmmAlertAnalyst
@AXAGC-991

Feature: NetReveal User Roles Access test - AMM Alert Analyst

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - AMM Alert Analyst
    When I log into NetReveal as "test_aml_alert_analyst"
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
      | My Work->My Notifications->Deleted Items                                  | visible     |
      | Back Office->Subjects->Customers                                          | visible     |
      | Back Office->Subjects->Associated Parties                                 | visible     |
      | Performance procedures->Session info (XML)                                | visible     |
    And I log out
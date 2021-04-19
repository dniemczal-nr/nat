#mvn clean verify -Dcucumber.filter.tags="@MenuItemsAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
@MainMenu
@NetReveal
@NetRevealSanity
@P1
@MenuItemsAccess
@UserRolesAccess
@NetRevealMenuItems

Feature: NetReveal User Roles Access test - EXT-TF L2 Investigator

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - EXT-TF L2 Investigator
    When I log into NetReveal as "l2investigator"
    And I am on Main Menu
    And I assert that menu items are:
      | menuItem                                 | status  |
      | Group Work->All Alerts                   | visible |
      | Group Work->All Cases                    | visible |
      | My Work->My Alerts->My Active Alerts     | visible |
      | My Work->My Alerts->Create Alert         | visible |
      | My Work->My Tasks->Daily View            | visible |
      | My Work->My Tasks->Weekly View           | visible |
      | My Work->My Tasks->Overdue               | visible |
      | My Work->My Notifications->Inbox         | visible |
      | My Work->My Notifications->Sent Items    | visible |
      | My Work->My Notifications->Deleted Items | visible |
      | My Work->Get Next Ext TF Alert           | visible |
      | My Work->My Cases->My Active Cases       | visible |
      | My Work->My Cases->Create Case           | visible |
      | Back Office->Subjects->Customers         | visible |
      | Back Office->Accounts                    | visible |
      | Free Text Search                         | visible |
      | Dashboards->Alerts Dashboard             | visible |
      | Dashboards->Cases Dashboard              | visible |
      | Command And Control->Report Builder      | visible |
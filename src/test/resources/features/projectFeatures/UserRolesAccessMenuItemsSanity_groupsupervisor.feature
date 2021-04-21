#mvn clean verify -Dcucumber.filter.tags="@MenuItemsAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@MainMenu
@NetReveal
@NetRevealIkano
@NetRevealSanity
@P1
@MenuItemsAccess
@UserRolesAccess

Feature: NetReveal User Roles Access test - groupsupervisor

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - groupsupervisor
    When I log into NetReveal as "groupsupervisor"
    And I am on Main Menu
    And I assert that menu items are:
      | menuItem                                     | status  |
	  | My Work->Home                                | visible |
	  | My Work->My Alerts->My Active Alerts         | visible |
      | My Work->My Alerts->Create Alert             | visible |
	  | My Work->Get Next Alert				         | visible |
	  | My Work->Get Next TF Alert				     | visible |
	  | My Work->Get Next SP Alert                   | visible |
	  | My Work->My Cases->My Active Cases           | visible |
      | My Work->My Cases->Create Case               | visible |
	  | My Work->My Minor Groups->My Minor Groups    | visible |
	  | My Work->My Minor Groups->Create Minor Group | visible |
	  | My Work->My Tasks->Daily View                | visible |
      | My Work->My Tasks->Weekly View               | visible |
      | My Work->My Tasks->Overdue                   | visible |
	  | My Work->My Delegated Tasks->Daily View      | visible |
	  | My Work->My Delegated Tasks->Weekly View     | visible |
	  | My Work->My Delegated Tasks->Overdue         | visible |
	  | My Work->My Notifications->Inbox             | visible |
      | My Work->My Notifications->Sent Items        | visible |
      | My Work->My Notifications->Deleted Items     | visible |
	  | Group Work->All Alerts                       | visible |
	  | Group Work->Historical Alerts                | visible |
	  | Group Work->Alerting Subjects                | visible |
	  | Group Work->All Cases                        | visible |
	  | Group Work->All Minor Groups                 | visible |
	  | Group Work->Transaction Worklist             | visible |
	  | Group Work->All Screening Batches            | visible |
	  | Back Office->Subjects->Customers             | visible |
	  | Back Office->Subjects->Associated Parties    | visible |
	  | Back Office->Subjects->Counterparties        | visible |
	  | Back Office->Accounts                        | visible |
	  | Back Office->Transactions                    | visible |
	  | Dashboards->Customer Risk Dashboard          | visible |
	  | Dashboards->Alerts Dashboard                 | visible |
	  | Dashboards->Cases Dashboard                  | visible |
	  | Dashboards->Transaction Filtering MIS        | visible |
	  | Dashboards->Transaction Filtering MIS Alerts | visible |
	  | Dashboards->Sanction & PEP MIS Alerts        | visible |
	  | Watchlist Manager->Ad hoc Lookup             | visible |
	  | Watchlist Manager->Email Admin Table         | visible |
	  | Command And Control->Report Builder          | visible |
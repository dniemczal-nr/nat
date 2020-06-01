#mvn clean verify -Dtags="@MenuItemsAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NoWLM
#@MainMenu
@NetReveal
@NetRevealAxa
@NetRevealSanity
@P1
@MenuItemsAccess
@UserRolesAccess
@AXAGC-991

Feature: NetReveal User Roles Access test - IT admin monitoring/dispositive

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - IT admin monitoring/dispositive
    When I log into NetReveal as "test_it_admin"
    And I am on Main Menu
    And I assert that menu items are:
      | menuItem                                                   | status  |
      | My Work->My Notifications->Deleted Items                   | visible |
      | Group Work->All Screening Batches                          | visible |
      | Administration->Connectivity->Dynamic DataSources          | visible |
      | Administration->Connectivity->DataSource Parameters        | visible |
      | Administration->Queuing and Routing->Manage Queues         | visible |
      | Administration->Queuing and Routing->Manage Subscribers    | visible |
      | Administration->Queuing and Routing->Manage Workflow Rules | visible |
      | Administration->Queuing and Routing->Manage Expressions    | visible |
      | Administration->Queuing and Routing->Import Configuration  | visible |
      | Administration->Queuing and Routing->Export Configuration  | visible |
      | Administration->Queuing and Routing->Reload Configuration  | visible |
      | Watchlist Manager->Administration->View Coverage Report    | visible |
      | Watchlist Manager->Ad hoc Lookup                           | visible |
      | Watchlist Manager->Email Admin Table                       | visible |
      | Performance procedures->Session info (XML)                 | visible |
    And I log out
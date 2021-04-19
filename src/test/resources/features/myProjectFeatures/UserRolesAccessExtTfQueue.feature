#mvn clean verify -Dcucumber.filter.tags="@MenuItemsAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
@MainMenu
@NetReveal
@NetRevealSanity
@P1
@MenuItemsAccess
@UserRolesAccess
@NetRevealMenuItems

Feature: NetReveal User Roles Access test - EXT-TF Queue Manager

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - EXT-TF Queue Manager
    When I log into NetReveal as "exttfqueues"
    And I am on Main Menu
    And I assert that menu items are:
      | menuItem                                                  | status  |
      | Administration->Queuing and Routing->Manage Queues        | visible |
      | Administration->Queuing and Routing->Manage Subscribers   | visible |
      | Administration->Queuing and Routing->Reload Configuration | visible |
      | Administration->Queuing and Routing->Import Configuration | visible |
      | Administration->Queuing and Routing->Export Configuration | visible |
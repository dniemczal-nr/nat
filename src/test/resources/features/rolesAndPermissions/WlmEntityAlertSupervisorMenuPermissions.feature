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
@CoeAnalyst
@AXAGC-991

Feature: NetReveal User Roles Access test - WLM Entity Alert Supervisor

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - WLM Entity Alert Supervisor
    When I log into NetReveal as "test_entity_alert_supervisor"
    And I am on Main Menu
    And I assert that menu items are:
      | menuItem                                                                  | status      |
      | My Work->Home                                                             | visible     |
      | My Work->My Alerts->My Active Alerts                                      | visible     |
      | My Work->My Cases->My Active Cases                                        | visible     |
      | My Work->My Cases->Create Case                                            | visible     |
      | My Work->My Minor Groups->My Minor Groups                                 | visible     |
      | My Work->My Minor Groups->Create Minor Group                              | visible     |
      | My Work->My Tasks->Daily View                                             | visible     |
      | My Work->My Tasks->Weekly View                                            | visible     |
      | My Work->My Tasks->Overdue                                                | visible     |
      | My Work->My Delegated Tasks->Daily View                                   | visible     |
      | My Work->My Delegated Tasks->Weekly View                                  | visible     |
      | My Work->My Delegated Tasks->Overdue                                      | visible     |
      | My Work->My Notifications->Inbox                                          | visible     |
      | My Work->My Notifications->Sent Items                                     | visible     |
      | My Work->My Notifications->Deleted Items                                  | visible     |
      | Group Work->All Alerts                                                    | visible     |
      | Group Work->All Cases                                                     | visible     |
      | Group Work->All Minor Groups                                              | visible     |
      | Group Work->WLM Cases                                                     | visible     |
      | Dashboards->Cases Dashboard                                               | visible     |
      | Administration->Queuing and Routing->Manage Queues                        | visible     |
      | Administration->Queuing and Routing->Manage Subscribers                   | visible     |
      | Performance procedures->Session info (XML)                                | visible     |
      | Performance procedures->Test EIM__uCreateCase WA results (XML)            | visible     |
      | Performance procedures->Test EIM__uCreateCase WA results (JSON)           | visible     |
    And I log out
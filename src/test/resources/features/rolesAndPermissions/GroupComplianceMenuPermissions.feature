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
@AmloDelegate
@AXAGC-991

Feature: NetReveal User Roles Access test - Group Compliance

  Background:
    Given I open NetReveal Environment

  Scenario: Test to check if all of the menu items are displayed correctly - Group Compliance
    When I log into NetReveal as "test_group_compliance"
    And I am on Main Menu
    And I assert that menu items are:
      | menuItem                                                | status  |
      | My Work->Home                                           | visible |
      | My Work->My Alerts->My Active Alerts                    | visible |
      | My Work->My Alerts->Create Alert                        | visible |
      | My Work->Get Next Alert                                 | visible |
      | My Work->Get Next AMM Alert                             | visible |
      | My Work->My Cases->My Active Cases                      | visible |
      | My Work->My Cases->Create Case                          | visible |
      | My Work->My Tasks->Daily View                           | visible |
      | My Work->My Tasks->Weekly View                          | visible |
      | My Work->My Tasks->Overdue                              | visible |
      | My Work->My Delegated Tasks->Daily View                 | visible |
      | My Work->My Delegated Tasks->Weekly View                | visible |
      | My Work->My Delegated Tasks->Overdue                    | visible |
      | My Work->My Notifications->Inbox                        | visible |
      | My Work->My Notifications->Sent Items                   | visible |
      | Group Work->All Alerts                                  | visible |
      | Group Work->Alerting Subjects                           | visible |
      | Group Work->All Cases                                   | visible |
      | Group Work->All Minor Groups                            | visible |
      | Group Work->WLM Cases                                   | visible |
      | Group Work->All Screening Batches                       | visible |
      | Administration->Queuing and Routing->Manage Queues      | visible |
      | Back Office->Subjects->Customers                        | visible |
      | Back Office->Subjects->Associated Parties               | visible |
      | Back Office->Operations                                 | visible |
      | Back Office->Policies                                   | visible |
      | Dashboards->Customer Risk Dashboard                     | visible |
      | Dashboards->Alerts Dashboard                            | visible |
      | Dashboards->Cases Dashboard                             | visible |
      | Dashboards->Sanction PEP MIS Alerts                     | visible |
      | Watchlist Manager->Administration->View Coverage Report | visible |
      | Watchlist Manager->Ad hoc Lookup                        | visible |
      | Performance procedures->Session info (XML)              | visible |
    And I log out
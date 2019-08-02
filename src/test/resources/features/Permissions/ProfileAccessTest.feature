#mvn clean verify -Dtags="@TC_PERMISSION_06" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NetReveal
#@NetRevealSanity
#@P1
#@NoWLM
#@MainMenu
@Permission


Feature: Profile access

  Background:
    Given I open NetReveal Environment


  @TC_PERMISSION_01
  Scenario: TC_PERMISSION_01
    When I log into NetReveal as "Admin"
    And I am on Main Menu
    #Change Password - todo
    And I assert that menu items are:
      | menuItem            | status  |
      | Watchlist Manager   | visible |
      | Administration      | visible |
      | Command And Control | visible |

#    todo
#    Configuration - która?
#    Export Configuration - która?
#    Import Configuration - która?
#    Reload Configuration - reloadować konfigurację w testach to trochę słabo (trzeba przegadać inny sposób
#    Other Menus for IT Administration - Które???
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_06
  Scenario: TC_PERMISSION_06
    When I log into NetReveal as "Administrateur SI"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                   | status      |
      | My Work->Home                                              | not visible |
      | My Work->My Alerts                                         | not visible |
      | My Work->My Alerts->My Active Alerts                       | not visible |
      | My Work->My Alerts->Create Alert                           | not visible |
      | My Work->Get Next Alert                                    | not visible |
      | My Work->My Cases                                          | not visible |
      | My Work->My Cases->My Active Cases                         | not visible |
      | My Work->My Cases->Create Case                             | not visible |
      | My Work->My Case Groups->My Case Groups                    | not visible |
      | My Work->My Case Groups->Create Case Group                 | not visible |
      | My Work->My Tasks                                          | not visible |
      | My Work->My Tasks->Daily View                              | not visible |
      | My Work->My Tasks->Weekly View                             | not visible |
      | My Work->My Tasks->Overdue                                 | not visible |
      | My Work->My Delegated Tasks                                | not visible |
      | My Work->My Delegated Tasks->Daily View                    | not visible |
      | My Work->My Delegated Tasks->Weekly View                   | not visible |
      | My Work->My Delegated Tasks->Overdue                       | not visible |
      | My Work->My Notifications                                  | not visible |
      | My Work->My Notifications->Inbox                           | not visible |
      | My Work->My Notifications->Sent Items                      | not visible |
      | My Work->My Notifications->Deleted Items                   | not visible |
      | Group Work->All Alerts                                     | not visible |
      | Group Work->All WLM Alerts by Identifier                   | not visible |
      | Group Work->All Cases                                      | not visible |
      | Group Work->All Case Groups                                | not visible |
      | Back Office->Subjects                                      | not visible |
      | Back Office->Subjects->Customers                           | not visible |
      | Back Office->Subjects->Connected Parties                   | not visible |
      | Back Office->Subjects->Counterparties                      | not visible |
      | Back Office->Accounts                                      | not visible |
      | Back Office->Transactions                                  | not visible |
      | Back Office->Events                                        | not visible |
      | Scenario Manager - AML                                     | not visible |
      | Scenario Manager - AML->Scenario Manager                   | not visible |
      | Scenario Manager - AML->Shared List Management             | not visible |
      | Scenario Manager - CDD                                     | not visible |
      | Scenario Manager - CDD->Risk Model Admin.                  | not visible |
      | Scenario Manager - CDD->Scenario Manager                   | not visible |
      | Scenario Manager - CDD->Shared List Management             | not visible |
      | Scenario Manager - CDD-> Rescore All                       | not visible |
      | Watchlist Manager                                          | not visible |
      | Watchlist Manager->Lists                                   | not visible |
      | Watchlist Manager->Business Areas                          | not visible |
      | Watchlist Manager->Processing                              | not visible |
      | Command And Control->Report Builder                        | not visible |
      | Administration->Authentication                             | not visible |
      | Administration->Authentication->Users                      | not visible |
      | Administration->Authentication->Groups                     | not visible |
      | Administration->Queuing and Routing                        | not visible |
      | Administration->Queuing and Routing->Manage Queues         | not visible |
      | Administration->Queuing and Routing->Manage Subscribers    | not visible |
      | Administration->Queuing and Routing->Manage Workflow Rules | not visible |
      | Administration->Queuing and Routing->Manage Expression     | not visible |
      | Administration->Queuing and Routing->Reload Configuration  | not visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_07
  Scenario: TC_PERMISSION_07
    When I log into NetReveal as "Administrateur SF"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                   | status      |
      | My Work->Home                              | not visible |
      | My Work->My Alerts                         | not visible |
      | My Work->My Alerts->My Active Alerts       | not visible |
      | My Work->My Alerts->Create Alert           | not visible |
      | My Work->Get Next Alert                    | not visible |
      | My Work->My Cases                          | not visible |
      | My Work->My Cases->My Active Cases         | not visible |
      | My Work->My Cases->Create Case             | not visible |
      | My Work->My Case Groups->My Case Groups    | not visible |
      | My Work->My Case Groups->Create Case Group | not visible |
      | My Work->My Tasks                          | not visible |
      | My Work->My Tasks->Daily View              | not visible |
      | My Work->My Tasks->Weekly View             | not visible |
      | My Work->My Tasks->Overdue                 | not visible |
      | My Work->My Delegated Tasks                | not visible |
      | My Work->My Delegated Tasks->Daily View    | not visible |
      | My Work->My Delegated Tasks->Weekly View   | not visible |
      | My Work->My Delegated Tasks->Overdue       | not visible |
      | My Work->My Notifications                  | not visible |
      | My Work->My Notifications->Inbox           | not visible |
      | My Work->My Notifications->Sent Items      | not visible |
      | My Work->My Notifications->Deleted Items   | not visible |
      | Group Work->All Alerts                     | not visible |
      | Group Work->All WLM Alerts by Identifier   | not visible |
      | Group Work->All Cases                      | not visible |
      | Group Work->All Case Groups                | not visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_08
  Scenario: TC_PERMISSION_08
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                   | status      |
      | My Work->Home                                              | not visible |
      | My Work->My Alerts                                         | not visible |
      | My Work->My Alerts->My Active Alerts                       | not visible |
      | My Work->My Alerts->Create Alert                           | not visible |
      | My Work->Get Next Alert                                    | not visible |
      | My Work->My Cases                                          | not visible |
      | My Work->My Cases->My Active Cases                         | not visible |
      | My Work->My Cases->Create Case                             | not visible |
      | My Work->My Case Groups->My Case Groups                    | not visible |
      | My Work->My Case Groups->Create Case Group                 | not visible |
      | My Work->My Tasks                                          | not visible |
      | My Work->My Tasks->Daily View                              | not visible |
      | My Work->My Tasks->Weekly View                             | not visible |
      | My Work->My Tasks->Overdue                                 | not visible |
      | My Work->My Delegated Tasks                                | not visible |
      | My Work->My Delegated Tasks->Daily View                    | not visible |
      | My Work->My Delegated Tasks->Weekly View                   | not visible |
      | My Work->My Delegated Tasks->Overdue                       | not visible |
      | My Work->My Notifications                                  | not visible |
      | My Work->My Notifications->Inbox                           | not visible |
      | My Work->My Notifications->Sent Items                      | not visible |
      | My Work->My Notifications->Deleted Items                   | not visible |
      | Group Work->All WLM Alerts by Identifier                   | not visible |
      | Scenario Manager - AML                                     | not visible |
      | Scenario Manager - AML->Scenario Manager                   | not visible |
      | Scenario Manager - AML->Shared List Management             | not visible |
      | Scenario Manager - CDD                                     | not visible |
      | Scenario Manager - CDD->Risk Model Admin                   | not visible |
      | Scenario Manager - CDD->Scenario Manager                   | not visible |
      | Scenario Manager - CDD->Shared List Management             | not visible |
      | Scenario Manager - CDD-> Rescore All                       | not visible |
      | Watchlist Manager                                          | not visible |
      | Watchlist Manager->Lists                                   | not visible |
      | Watchlist Manager->Administration                          | not visible |
      | Watchlist Manager->Business Areas                          | not visible |
      | Watchlist Manager->Processing                              | not visible |
      | Command And Control->Configuration                         | not visible |
      | Command And Control->Export Configuration                  | not visible |
      | Command And Control->Import Configuration                  | not visible |
      | Command And Control->Reload Configuration                  | not visible |
      | Administration                                             | not visible |
      | Administration->Authentication                             | not visible |
      | Administration->Authentication->Users                      | not visible |
      | Administration->Authentication->Groups                     | not visible |
      | Administration->Queuing and Routing                        | not visible |
      | Administration->Queuing and Routing->Manage Queues         | not visible |
      | Administration->Queuing and Routing->Manage Subscribers    | not visible |
      | Administration->Queuing and Routing->Manage Workflow Rules | not visible |
      | Administration->Queuing and Routing->Manage Expression     | not visible |
      | Administration->Queuing and Routing->Reload Configuration  | not visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_09
  Scenario: TC_PERMISSION_09
    When I log into NetReveal as "Investigateur N1"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                   | status      |
      | Group Work->All WLM Alerts by Identifier                   | not visible |
      | Scenario Manager - AML                                     | not visible |
      | Scenario Manager - AML->Scenario Manager                   | not visible |
      | Scenario Manager - AML->Shared List Management             | not visible |
      | Scenario Manager - CDD                                     | not visible |
      | Scenario Manager - CDD->Risk Model Admin                   | not visible |
      | Scenario Manager - CDD->Scenario Manager                   | not visible |
      | Scenario Manager - CDD->Shared List Management             | not visible |
      | Scenario Manager - CDD->Rescore All                       | not visible |
      | Watchlist Manager                                          | not visible |
      | Watchlist Manager->Lists                                   | not visible |
      | Watchlist Manager->Administration                          | not visible |
      | Watchlist Manager->Business Areas                          | not visible |
      | Watchlist Manager->Processing                              | not visible |
      | Command And Control->Configuration                         | not visible |
      | Command And Control->Export Configuration                  | not visible |
      | Command And Control->Import Configuration                  | not visible |
      | Command And Control->Reload Configuration                  | not visible |
      | Administration                                             | not visible |
      | Administration->Authentication                             | not visible |
      | Administration->Authentication->Users                      | not visible |
      | Administration->Authentication->Groups                     | not visible |
      | Administration->Queuing and Routing                        | not visible |
      | Administration->Queuing and Routing->Manage Queues         | not visible |
      | Administration->Queuing and Routing->Manage Subscribers    | not visible |
      | Administration->Queuing and Routing->Manage Workflow Rules | not visible |
      | Administration->Queuing and Routing->Manage Expression     | not visible |
      | Administration->Queuing and Routing->Reload Configuration  | not visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_10
  Scenario: TC_PERMISSION_10
    When I log into NetReveal as "Investigateur N2"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                   | status      |
      | Group Work->All WLM Alerts by Identifier                   | not visible |
      | Scenario Manager - AML                                     | not visible |
      | Scenario Manager - AML->Scenario Manager                   | not visible |
      | Scenario Manager - AML->Shared List Management             | not visible |
      | Scenario Manager - CDD                                     | not visible |
      | Scenario Manager - CDD->Risk Model Admin                   | not visible |
      | Scenario Manager - CDD->Scenario Manager                   | not visible |
      | Scenario Manager - CDD->Shared List Management             | not visible |
      | Scenario Manager - CDD-> Rescore All                       | not visible |
      | Watchlist Manager                                          | not visible |
      | Watchlist Manager->Lists                                   | not visible |
      | Watchlist Manager->Administration                          | not visible |
      | Watchlist Manager->Business Areas                          | not visible |
      | Watchlist Manager->Processing                              | not visible |
      | Command And Control->Configuration                         | not visible |
      | Command And Control->Export Configuration                  | not visible |
      | Command And Control->Import Configuration                  | not visible |
      | Command And Control->Reload Configuration                  | not visible |
      | Administration->Authentication                             | not visible |
      | Administration->Authentication->Users                      | not visible |
      | Administration->Authentication->Groups                     | not visible |
      | Administration->Queuing and Routing->Manage Queues         | not visible |
      | Administration->Queuing and Routing->Manage Workflow Rules | not visible |
      | Administration->Queuing and Routing->Manage Expression     | not visible |
      | Administration->Queuing and Routing->Reload Configuration  | not visible |

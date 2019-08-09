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


  @TC_ADMIN_IT_01
  Scenario: TC_ADMIN_IT_01
    When I log into NetReveal as "Administrateur IT"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                   | status  |
      | Administration->Queuing and Routing->Manage Queues         | visible |
      | Administration->Queuing and Routing->Manage Subscribers    | visible |
      | Administration->Queuing and Routing->Manage Workflow Rules | visible |
      | Administration->Queuing and Routing->Manage Expressions    | visible |
      | Administration->Queuing and Routing->Reload Configuration  | visible |
#      | Administration->Users and groups                           | visible | menu option not exist at the moment
      | Application Builder                                        | visible |
      | Workflow Configurator                                      | visible |
      | Services Manager                                           | visible |
      | Command And Control                                        | visible |
    And I am on Main Menu
    And I am logging out

  @TC_ADMIN_IT_02
  Scenario: TC_ADMIN_IT_02
    When I log into NetReveal as "Administrateur IT"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                               | status      |
      | Administration->Authentication->Users  | not visible |
      | Administration->Authentication->Groups | not visible |
#      | Customer data                    | not visible | - needs to be defined
#      | Account data                     | not visible | - needs to be defined
#      | Alerts data                      | not visible | - needs to be defined
#      | Cases data                       | not visible | - needs to be defined

    And I am on Main Menu
    And I am logging out

  @TC_AUDIT_01
  Scenario: TC_AUDIT_01
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                  | status  |
      | Change Password                           | visible |
      | Group Work                                | visible |
      | Group Work->All Alerts                    | visible |
      | Group Work->All Cases                     | visible |
      | Group Work->All Case Groups               | visible |
      | Back Office                               | visible |
      | Back Office->Subjects                     | visible |
      | Back Office->Subjects->Customers          | visible |
      | Back Office->Subjects->Associated Parties | visible |
      | Back Office->Subjects->Counterparties     | visible |
      | Back Office->Accounts                     | visible |
      | Back Office->Transactions                 | visible |
      | Back Office->Events                       | visible |
      | Command And Control                       | visible |
      | Command And Control->Report Builder       | visible |
    And I am on Main Menu
    And I am logging out


  @TC_ADMIN_SF_01
  Scenario: TC_ADMIN_SF_01
    When I log into NetReveal as "Administrateur SF"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                           | status  |
      | Scenario Manager - AML Suspicious Activity                         | visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager       | visible |
      | Scenario Manager - AML Suspicious Activity->Shared List Management | visible |
      | Scenario Manager - CDD                                             | visible |
      | Scenario Manager - CDD->Risk Model Administration                  | visible |
      | Scenario Manager - CDD->Scenario Manager                           | visible |
      | Scenario Manager - CDD->Shared List Management                     | visible |
      | Scenario Manager - CDD->Rescore All                                | visible |
      | Watchlist Manager                                                  | visible |
      | Watchlist Manager->Lists                                           | visible |
      | Watchlist Manager->Administration                                  | visible |
      | Watchlist Manager->Business Areas                                  | visible |
      | Watchlist Manager->Processing                                      | visible |
      | Command And Control                                                | visible |
      | Command And Control->Configuration                                 | visible |
      | Command And Control->Export Configuration                          | visible |
      | Command And Control->Import Configuration                          | visible |
      | Command And Control->Reload Configuration                          | visible |
      | Command And Control->Report Builder                                | visible |
      | Administration->Authentication                                     | visible |
      | Administration->Authentication->Users                              | visible |
      | Administration->Authentication->Groups                             | visible |
      | Administration->Queuing and Routing                                | visible |
      | Administration->Queuing and Routing->Manage Queues                 | visible |
      | Administration->Queuing and Routing->Manage Subscribers            | visible |
      | Administration->Queuing and Routing->Manage Workflow Rules         | visible |
      | Administration->Queuing and Routing->Manage Expressions            | visible |
      | Administration->Queuing and Routing->Reload Configuration          | visible |
    And I am on Main Menu
    And I am logging out


  @TC_ADMIN_SF_02
  Scenario: TC_ADMIN_SF_02
    When I log into NetReveal as "Administrateur SF"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem | status |
#      | Customer data                                                | not visible | - needs to be defined
#      | Account data                                                 | not visible | - needs to be defined
#      | Alerts data                                                  | not visible | - needs to be defined
#      | Cases data                                                   | not visible | - needs to be defined
    And I am on Main Menu
    And I am logging out

  @TC_ADMIN_US_01
  Scenario: TC_ADMIN_US_01
    When I log into NetReveal as "Administrateur Utilisateur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                               | status  |
      | Administration->Authentication->Users  | visible |
      | Administration->Authentication->Groups | visible |
    And I am on Main Menu
    And I am logging out


  @TC_ADMIN_US_02
  Scenario: TC_ADMIN_US_02
    When I log into NetReveal as "Administrateur Utilisateur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                   | status      |
#      | Customer data                                                | not visible | - needs to be defined
#      | Account data                                                 | not visible | - needs to be defined
#      | Alerts data                                                  | not visible | - needs to be defined
#      | Cases data                                                   | not visible | - needs to be defined
      | Administration->Queuing and Routing->Manage Queues         | not visible |
      | Administration->Queuing and Routing->Manage Subscribers    | not visible |
      | Administration->Queuing and Routing->Manage Workflow Rules | not visible |
      | Administration->Queuing and Routing->Manage Expression     | not visible |
      | Administration->Queuing and Routing->Reload Configuration  | not visible |
      | Application Builder                                        | not visible |
      | Workflow Configurator                                      | not visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_01
  Scenario: TC_PERMISSION_01
    When I log into NetReveal as "Admin"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                  | status  |
      | Change Password                           | visible |
      | Watchlist Manager                         | visible |
      | Administration                            | visible |
      | Command And Control                       | visible |
      | Command And Control->Configuration        | visible |
      | Command And Control->Export Configuration | visible |
      | Command And Control->Import Configuration | visible |
      | Command And Control->Reload Configuration | visible |
#    todo
#    Other Menus for IT Administration - Które???
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_02
  Scenario: TC_PERMISSION_02
    When I log into NetReveal as "Administrateur SF"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                           | status  |
      | Change Password                                                    | visible |
      | Logout                                                             | visible |
      | Scenario Manager - AML Suspicious Activity                         | visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager       | visible |
      | Scenario Manager - AML Suspicious Activity->Shared List Management | visible |
      | Scenario Manager - CDD                                             | visible |
      | Scenario Manager - CDD->Risk Model Administration                  | visible |
      | Scenario Manager - CDD->Scenario Manager                           | visible |
      | Watchlist Manager                                                  | visible |
      | Watchlist Manager->Lists                                           | visible |
      | Watchlist Manager->Administration                                  | visible |
      | Watchlist Manager->Business Areas                                  | visible |
      | Watchlist Manager->Processing                                      | visible |
      | Command And Control                                                | visible |
      | Command And Control->Configuration                                 | visible |
      | Command And Control->Export Configuration                          | visible |
      | Command And Control->Import Configuration                          | visible |
      | Command And Control->Reload Configuration                          | visible |
      | Command And Control->Report Builder                                | visible |
      | Administration                                                     | visible |
      | Administration->Authentication                                     | visible |
      | Administration->Authentication->Users                              | visible |
      | Administration->Authentication->Groups                             | visible |
      | Administration->Queuing and Routing                                | visible |
      | Administration->Queuing and Routing->Manage Queues                 | visible |
      | Administration->Queuing and Routing->Manage Subscribers            | visible |
      | Administration->Queuing and Routing->Manage Workflow Rules         | visible |
      | Administration->Queuing and Routing->Manage Expression             | visible |
      | Administration->Queuing and Routing->Reload Configuration          | visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_03
  Scenario: TC_PERMISSION_03
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                           | status  |
      | Change Password                                                    | visible |
      | Logout                                                             | visible |
      | Group Work                                                         | visible |
      | Group Work->All Alerts                                             | visible |
      | Group Work->All Cases                                              | visible |
      | Group Work->All Case Groups                                        | visible |
      | Back Office                                                        | visible |
      | Back Office->Subjects                                              | visible |
      | Back Office->Subjects->Customers                                   | visible |
      | Back Office->Subjects->Connected Parties                           | visible |
      | Back Office->Subjects->Counterparties                              | visible |
      | Back Office->Accounts                                              | visible |
      | Back Office->Transactions                                          | visible |
      | Back Office->Events                                                | visible |
      | Command And Control                                                | visible |
      | Command And Control->Report Builder                                | visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_04
  Scenario: TC_PERMISSION_04
    When I log into NetReveal as "Investigateur N1"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                           | status  |
      | Home Page                                                          | visible |
      | Change Password                                                    | visible |
      | Logout                                                             | visible |
      | My Work                                                            | visible |
      | My Work->Home                                                      | visible |
      | My Work->My Alerts                                                 | visible |
      | My Work->My Alerts->My Active Alerts                               | visible |
      | My Work->My Alerts->Create Alert                                   | visible |
      | My Work->Get Next Alert                                            | visible |
      | My Work->My Cases                                                  | visible |
      | My Work->My Cases->My Active Cases                                 | visible |
      | My Work->My Cases->Create Case                                     | visible |
      | My Work->My Case Groups->My Case Groups                            | visible |
      | My Work->My Case Groups->Create Case Group                         | visible |
      | My Work->My Tasks                                                  | visible |
      | My Work->My Tasks->Daily View                                      | visible |
      | My Work->My Tasks->Weekly View                                     | visible |
      | My Work->My Tasks->Overdue                                         | visible |
      | My Work->My Delegated Tasks                                        | visible |
      | My Work->My Delegated Tasks->Daily View                            | visible |
      | My Work->My Delegated Tasks->Weekly View                           | visible |
      | My Work->My Delegated Tasks->Overdue                               | visible |
      | My Work->My Notifications                                          | visible |
      | My Work->My Notifications->Inbox                                   | visible |
      | My Work->My Notifications->Sent Items                              | visible |
      | My Work->My Notifications->Deleted Items                           | visible |
      | Group Work                                                         | visible |
      | Group Work->All Alerts                                             | visible |
      | Group Work->All WLM Alerts by Identifier                           | visible |
      | Group Work->All Cases                                              | visible |
      | Group Work->All Case Groups                                        | visible |
      | Back Office                                                        | visible |
      | Back Office->Subjects                                              | visible |
      | Back Office->Subjects->Customers                                   | visible |
      | Back Office->Subjects->Connected Parties                           | visible |
      | Back Office->Subjects->Counterparties                              | visible |
      | Back Office->Accounts                                              | visible |
      | Back Office->Transactions                                          | visible |
      | Back Office->Events                                                | visible |
      | Command And Control                                                | visible |
      | Command And Control->Report Builder                                | visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_05
  Scenario: TC_PERMISSION_05
    When I log into NetReveal as "Investigateur N2"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                           | status  |
      | Home Page                                                          | visible |
      | Change Password                                                    | visible |
      | Logout                                                             | visible |
      | My Work                                                            | visible |
      | My Work->Home                                                      | visible |
      | My Work->My Alerts                                                 | visible |
      | My Work->My Alerts->My Active Alerts                               | visible |
      | My Work->My Alerts->Create Alert                                   | visible |
      | My Work->Get Next Alert                                            | visible |
      | My Work->My Cases                                                  | visible |
      | My Work->My Cases->My Active Cases                                 | visible |
      | My Work->My Cases->Create Case                                     | visible |
      | My Work->My Case Groups->My Case Groups                            | visible |
      | My Work->My Case Groups->Create Case Group                         | visible |
      | My Work->My Tasks                                                  | visible |
      | My Work->My Tasks->Daily View                                      | visible |
      | My Work->My Tasks->Weekly View                                     | visible |
      | My Work->My Tasks->Overdue                                         | visible |
      | My Work->My Delegated Tasks                                        | visible |
      | My Work->My Delegated Tasks->Daily View                            | visible |
      | My Work->My Delegated Tasks->Weekly View                           | visible |
      | My Work->My Delegated Tasks->Overdue                               | visible |
      | My Work->My Notifications                                          | visible |
      | My Work->My Notifications->Inbox                                   | visible |
    And I am on Main Menu
    And I am logging out

  @TC_PERMISSION_06
  Scenario: TC_PERMISSION_06
    When I log into NetReveal as "Administrateur SI"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                           | status      |
      | My Work->Home                                                      | not visible |
      | My Work->My Alerts                                                 | not visible |
      | My Work->My Alerts->My Active Alerts                               | not visible |
      | My Work->My Alerts->Create Alert                                   | not visible |
      | My Work->Get Next Alert                                            | not visible |
      | My Work->My Cases                                                  | not visible |
      | My Work->My Cases->My Active Cases                                 | not visible |
      | My Work->My Cases->Create Case                                     | not visible |
      | My Work->My Case Groups->My Case Groups                            | not visible |
      | My Work->My Case Groups->Create Case Group                         | not visible |
      | My Work->My Tasks                                                  | not visible |
      | My Work->My Tasks->Daily View                                      | not visible |
      | My Work->My Tasks->Weekly View                                     | not visible |
      | My Work->My Tasks->Overdue                                         | not visible |
      | My Work->My Delegated Tasks                                        | not visible |
      | My Work->My Delegated Tasks->Daily View                            | not visible |
      | My Work->My Delegated Tasks->Weekly View                           | not visible |
      | My Work->My Delegated Tasks->Overdue                               | not visible |
      | My Work->My Notifications                                          | not visible |
      | My Work->My Notifications->Inbox                                   | not visible |
      | My Work->My Notifications->Sent Items                              | not visible |
      | My Work->My Notifications->Deleted Items                           | not visible |
      | Group Work->All Alerts                                             | not visible |
      | Group Work->All WLM Alerts by Identifier                           | not visible |
      | Group Work->All Cases                                              | not visible |
      | Group Work->All Case Groups                                        | not visible |
      | Back Office->Subjects                                              | not visible |
      | Back Office->Subjects->Customers                                   | not visible |
      | Back Office->Subjects->Connected Parties                           | not visible |
      | Back Office->Subjects->Counterparties                              | not visible |
      | Back Office->Accounts                                              | not visible |
      | Back Office->Transactions                                          | not visible |
      | Back Office->Events                                                | not visible |
      | Scenario Manager - AML Suspicious Activity                         | not visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager       | not visible |
      | Scenario Manager - AML Suspicious Activity->Shared List Management | not visible |
      | Scenario Manager - CDD                                             | not visible |
      | Scenario Manager - CDD->Risk Model Admin.                          | not visible |
      | Scenario Manager - CDD->Scenario Manager                           | not visible |
      | Scenario Manager - CDD->Shared List Management                     | not visible |
      | Scenario Manager - CDD-> Rescore All                               | not visible |
      | Watchlist Manager                                                  | not visible |
      | Watchlist Manager->Lists                                           | not visible |
      | Watchlist Manager->Business Areas                                  | not visible |
      | Watchlist Manager->Processing                                      | not visible |
      | Command And Control->Report Builder                                | not visible |
      | Administration->Authentication                                     | not visible |
      | Administration->Authentication->Users                              | not visible |
      | Administration->Authentication->Groups                             | not visible |
      | Administration->Queuing and Routing                                | not visible |
      | Administration->Queuing and Routing->Manage Queues                 | not visible |
      | Administration->Queuing and Routing->Manage Subscribers            | not visible |
      | Administration->Queuing and Routing->Manage Workflow Rules         | not visible |
      | Administration->Queuing and Routing->Manage Expression             | not visible |
      | Administration->Queuing and Routing->Reload Configuration          | not visible |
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
      | menuItem                                                           | status      |
      | My Work->Home                                                      | not visible |
      | My Work->My Alerts                                                 | not visible |
      | My Work->My Alerts->My Active Alerts                               | not visible |
      | My Work->My Alerts->Create Alert                                   | not visible |
      | My Work->Get Next Alert                                            | not visible |
      | My Work->My Cases                                                  | not visible |
      | My Work->My Cases->My Active Cases                                 | not visible |
      | My Work->My Cases->Create Case                                     | not visible |
      | My Work->My Case Groups->My Case Groups                            | not visible |
      | My Work->My Case Groups->Create Case Group                         | not visible |
      | My Work->My Tasks                                                  | not visible |
      | My Work->My Tasks->Daily View                                      | not visible |
      | My Work->My Tasks->Weekly View                                     | not visible |
      | My Work->My Tasks->Overdue                                         | not visible |
      | My Work->My Delegated Tasks                                        | not visible |
      | My Work->My Delegated Tasks->Daily View                            | not visible |
      | My Work->My Delegated Tasks->Weekly View                           | not visible |
      | My Work->My Delegated Tasks->Overdue                               | not visible |
      | My Work->My Notifications                                          | not visible |
      | My Work->My Notifications->Inbox                                   | not visible |
      | My Work->My Notifications->Sent Items                              | not visible |
      | My Work->My Notifications->Deleted Items                           | not visible |
      | Group Work->All WLM Alerts by Identifier                           | not visible |
      | Scenario Manager - AML Suspicious Activity                         | not visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager       | not visible |
      | Scenario Manager - AML Suspicious Activity->Shared List Management | not visible |
      | Scenario Manager - CDD                                             | not visible |
      | Scenario Manager - CDD->Risk Model Admin                           | not visible |
      | Scenario Manager - CDD->Scenario Manager                           | not visible |
      | Scenario Manager - CDD->Shared List Management                     | not visible |
      | Scenario Manager - CDD-> Rescore All                               | not visible |
      | Watchlist Manager                                                  | not visible |
      | Watchlist Manager->Lists                                           | not visible |
      | Watchlist Manager->Administration                                  | not visible |
      | Watchlist Manager->Business Areas                                  | not visible |
      | Watchlist Manager->Processing                                      | not visible |
      | Command And Control->Configuration                                 | not visible |
      | Command And Control->Export Configuration                          | not visible |
      | Command And Control->Import Configuration                          | not visible |
      | Command And Control->Reload Configuration                          | not visible |
      | Administration                                                     | not visible |
      | Administration->Authentication                                     | not visible |
      | Administration->Authentication->Users                              | not visible |
      | Administration->Authentication->Groups                             | not visible |
      | Administration->Queuing and Routing                                | not visible |
      | Administration->Queuing and Routing->Manage Queues                 | not visible |
      | Administration->Queuing and Routing->Manage Subscribers            | not visible |
      | Administration->Queuing and Routing->Manage Workflow Rules         | not visible |
      | Administration->Queuing and Routing->Manage Expression             | not visible |
      | Administration->Queuing and Routing->Reload Configuration          | not visible |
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
      | Scenario Manager - CDD->Rescore All                        | not visible |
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
      | menuItem                                                           | status      |
      | Group Work->All WLM Alerts by Identifier                           | not visible |
      | Scenario Manager - AML Suspicious Activity                         | not visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager       | not visible |
      | Scenario Manager - AML Suspicious Activity->Shared List Management | not visible |
      | Scenario Manager - CDD                                             | not visible |
      | Scenario Manager - CDD->Risk Model Admin                           | not visible |
      | Scenario Manager - CDD->Scenario Manager                           | not visible |
      | Scenario Manager - CDD->Shared List Management                     | not visible |
      | Scenario Manager - CDD-> Rescore All                               | not visible |
      | Watchlist Manager                                                  | not visible |
      | Watchlist Manager->Lists                                           | not visible |
      | Watchlist Manager->Administration                                  | not visible |
      | Watchlist Manager->Business Areas                                  | not visible |
      | Watchlist Manager->Processing                                      | not visible |
      | Command And Control->Configuration                                 | not visible |
      | Command And Control->Export Configuration                          | not visible |
      | Command And Control->Import Configuration                          | not visible |
      | Command And Control->Reload Configuration                          | not visible |
      | Administration->Authentication                                     | not visible |
      | Administration->Authentication->Users                              | not visible |
      | Administration->Authentication->Groups                             | not visible |
      | Administration->Queuing and Routing->Manage Queues                 | not visible |
      | Administration->Queuing and Routing->Manage Workflow Rules         | not visible |
      | Administration->Queuing and Routing->Manage Expression             | not visible |
      | Administration->Queuing and Routing->Reload Configuration          | not visible |
    And I am on Main Menu
    And I am logging out

  @TC_AUDIT_02
  Scenario: TC_AUDIT_02
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I open first available alert
    Then I assert that access to Alert actions is forbidden
    And I assert that modification of alert fields is forbidden


  @TC_AUDIT_03
  Scenario: TC_AUDIT_03
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"

    #todo
    And I open first available case
    Then I assert that access to case data is forbidden
    And I assert that modification of case fields is forbidden
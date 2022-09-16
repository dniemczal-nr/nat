@SNBV8
@SNBV8_685

Feature: SNBV8-685 - Base Platform Configuration -Menu Items

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "opssupervisor"

  @SNBV8_685a
  Scenario Outline: Add new role - Operations Supervisor - Checking Menu Items
    When I am on Main Menu
    Then I open menu item: "<page>"
    And I wait here for: "2" seconds

    Examples:
      | page                                                                      |
      | My Work->Home                                                             |
      | My Work->My Alerts->My Active Alerts                                      |
      | My Work->My Alerts->Create Alert                                          |
      | My Work->Get Next SP Alert                                                |
      | My Work->My Tasks->Daily View                                             |
      | My Work->My Tasks->Weekly View                                            |
      | My Work->My Tasks->Overdue                                                |
      | My Work->My Delegated Tasks->Daily View                                   |
      | My Work->My Delegated Tasks->Weekly View                                  |
      | My Work->My Delegated Tasks->Overdue                                      |
      | My Work->My Notifications->Inbox                                          |
      | My Work->My Notifications->Sent Items                                     |
      | My Work->My Notifications->Deleted Items                                  |
      | Group Work->All Alerts                                                    |
      | Group Work->Alerting Subjects                                             |
      | Group Work->All Screening Batches                                         |
      | Back Office->Subjects->Customers                                          |
      | Back Office->Subjects->Associated Parties                                 |
      | Back Office->Accounts                                                     |
      | Back Office->Transactions                                                 |
      | Back Office->Cards                                                        |
      | Back Office->Events                                                       |
      | Dashboards->Customer Risk Dashboard                                       |
      | Dashboards->Alerts Dashboard                                              |
      | Dashboards->Sanction & PEP MIS Alerts                                     |
      | Administration->Queuing and Routing->Manage Queues                        |
      | Administration->Queuing and Routing->Manage Subscribers                   |
      | Administration->Queuing and Routing->Manage Expressions                   |
      | Administration->Queuing and Routing->Import Configuration                 |
      | Administration->Queuing and Routing->Export Configuration                 |
      | Administration->Queuing and Routing->Reload Configuration                 |
      |Watchlist Manager->Lists->Standard Lists                                   |
      | Watchlist Manager->Lists->Worldcheck                                      |
      | Watchlist Manager->Ad hoc Lookup                                          |
      | Watchlist Manager->Email Admin Table                                      |
      | Command And Control->Report Builder                                       |
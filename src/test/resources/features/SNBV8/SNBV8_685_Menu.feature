@SNBV8
@SNBV8_685

Feature: SNBV8-685 - Base Platform Configuration -Menu Items

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "opssupervisor"

  @SNBV8_685a
  Scenario Outline: Add new role - Operations Supervisor - Checking Menu Items
    When I am on Main Menu
    And I open menu item: "<page>"
    And I wait here for: "2" seconds
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | page                                                                      | title                                               |
      | My Work->Home                                                             |                                                     |
      | My Work->My Alerts->My Active Alerts                                      | My Alerts                                           |
      | My Work->My Alerts->Create Alert                                          | Create Alert                                        |
      | My Work->Get Next SP Alert                                                   |                                                     |
      | My Work->My Tasks->Daily View                                             | My Tasks                                            |
      | My Work->My Tasks->Weekly View                                            | My Tasks                                            |
      | My Work->My Tasks->Overdue                                                | My Tasks                                            |
      | My Work->My Delegated Tasks->Daily View                                   | My Delegated Tasks                                  |
      | My Work->My Delegated Tasks->Weekly View                                  | My Delegated Tasks                                  |
      | My Work->My Delegated Tasks->Overdue                                      | My Delegated Tasks                                  |
      | My Work->My Notifications->Inbox                                          | Notifications                                       |
      | My Work->My Notifications->Sent Items                                     | Notifications                                       |
      | My Work->My Notifications->Deleted Items                                  | Notifications                                       |
      | Group Work->All Alerts                                                    | Search Alerts                                       |
      | Group Work->Alerting Subjects                                             | Alerting Subjects                                   |
      | Group Work->All Screening Batches                                         | All Screening Batches                               |
      | Back Office->Subjects->Customers                                          | Search Subjects                                     |
      | Back Office->Subjects->Associated Parties                                 | Search Subjects                                     |
      | Back Office->Cards                                                        | Search Cards                                        |
      | Back Office->Accounts                                                     | Search Accounts                                     |
      | Back Office->Transactions                                                 | Search Transactions                                 |
      | Back Office->Events                                                       | Search Events                                       |
      | Dashboards->Customer Risk Dashboard                                       | Customer Risk Dashboard                             |
      | Dashboards->Alerts Dashboard                                              | Alerts Dashboard                                    |
      | Dashboards->Sanction & PEP MIS Alerts                                     | Sanction & PEP MIS                                  |
      | Administration->Queuing and Routing->Manage Queues                        | Manage Queues                                       |
      | Administration->Queuing and Routing->Manage Subscribers                   | Manage Subscribers                                  |
      | Administration->Queuing and Routing->Reload Configuration                 | Reload Configuration                                |
      | Administration->Queuing and Routing->Manage Expressions                   | Manage Expressions                                  |
      | Administration->Queuing and Routing->Import Configuration                 | Import Workflow Rules Configuration                 |
      | Administration->Queuing and Routing->Export Configuration                 | Export Configuration                                |
      |Watchlist Manager->Lists->Standard Lists                                     | Standard List Manager   |
      | Watchlist Manager->Lists->Worldcheck                                        | Worldcheck List Manager |
      | Watchlist Manager->Ad hoc Lookup                                            | Ad hoc Lookup                                       |
      | Watchlist Manager->Email Admin Table                                        | Email Request Admin Table                           |
      | Command And Control->Report Builder                                         | Report Builder                                      |
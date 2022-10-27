#mvn clean verify -Dcucumber.filter.tags="@SNBV8_688a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_688
@SNBV8_688a

Feature: SNBV8-688 Add new role - Sanctions Supervisor - Menu Items

  Background:
    Given I open NetReveal Environment

  Scenario Outline: For asserting Sanctions Supervisor that all of the menu items are displayed correctly
    When I log into NetReveal as "sanctsupervisor"
    And I am on Main Menu
    And I open menu item: "<ssmenuitem>"
    And I wait here for: "3" seconds
    Then I assert that the title of the page contains: "<title>"
    Examples:
      | ssmenuitem                                                | title                     |
      | My Work->Home                                             |                           |
      | My Work->My Alerts->My Active Alerts                      | My Alert                  |
      | My Work->My Alerts->Create Alert                          | Create Alert              |
      | My Work->Get Next SP Alert                                |                           |
      | My Work->My Tasks->Daily View                             | My Tasks                  |
      | My Work->My Tasks->Weekly View                            | My Tasks                  |
      | My Work->My Tasks->Overdue                                | My Tasks                  |
      | My Work->My Delegated Tasks->Daily View                   | My Delegated Tasks        |
      | My Work->My Delegated Tasks->Weekly View                  | My Delegated Tasks        |
      | My Work->My Delegated Tasks->Overdue                      | My Delegated Tasks        |
      | My Work->My Notifications->Inbox                          | Notifications             |
      | My Work->My Notifications->Sent Items                     | Notifications             |
      | My Work->My Notifications->Deleted Items                  | Notifications             |
      | Group Work->All Alerts                                    | Search Alerts             |
      | Group Work->Alerting Subjects                             | Alerting Subjects         |
      | Group Work->All Screening Batches                         | All Screening Batches     |
      | Back Office->Subjects->Customers                          | Search Subjects           |
      | Back Office->Subjects->Associated Parties                 | Search Subjects           |
      | Back Office->Accounts                                     | Search Accounts           |
      | Back Office->Transactions                                 | Search Transactions       |
      | Back Office->Cards                                        |                           |
      | Back Office->Events                                       |                           |
      | Dashboards->Customer Risk Dashboard                       | Customer Risk Dashboard   |
      | Dashboards->Alerts Dashboard                              | Alerts Dashboard          |
      | Dashboards->Sanction & PEP MIS Alerts                     | Sanction & PEP MIS        |
      | Watchlist Manager->Lists->Standard Lists                  | Standard List Manager     |
      | Watchlist Manager->Lists->Worldcheck                      | Worldcheck List Manager   |
      | Watchlist Manager->Ad hoc Lookup                          | Ad hoc Lookup             |
      | Watchlist Manager->Email Admin Table                      | Email Request Admin Table |
      | Administration->Queuing and Routing->Manage Queues        | Manage Queues             |
      | Administration->Queuing and Routing->Manage Subscribers   | Manage Subscribers        |
      | Administration->Queuing and Routing->Manage Expressions   | Manage Expressions        |
      | Administration->Queuing and Routing->Import Configuration | Import Workflow Rules     |
      | Administration->Queuing and Routing->Export Configuration | Export Configuration      |
      | Administration->Queuing and Routing->Reload Configuration |                           |
      | Command And Control->Report Builder                       | Report Builder            |
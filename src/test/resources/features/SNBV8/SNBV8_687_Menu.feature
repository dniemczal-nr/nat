#clean verify -Dcucumber.filter.tags=@SNBV8_687a -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_687
@SNBV8_687a

Feature: SNBV8-687 - WLM S&P Screen Changes - Sanctions Investigator - Menu Items

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "sanctinvestigator"

  Scenario Outline: Add new role - Sanctions Investigator - Checking Menu Items
    When I am on Main Menu
    And I open menu item: "<oimenuitem>"
    And I wait here for: "1" seconds
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | oimenuitem                                                                  | title                               |
      | My Work->Home                                                               | Home Page                           |
      | My Work->My Alerts->My Active Alerts                                        | My Alerts                           |
      | My Work->My Alerts->Create Alert                                            | Create Alert                        |
      | My Work->Get Next SP Alert                                                  |                                     |
      | My Work->My Tasks->Daily View                                               | My Tasks - Daily View               |
      | My Work->My Tasks->Weekly View                                              | My Tasks - Weekly View              |
      | My Work->My Tasks->Overdue                                                  | My Tasks - Overdue View             |
      | My Work->My Delegated Tasks->Daily View                                     | My Delegated Tasks - Daily View     |
      | My Work->My Delegated Tasks->Weekly View                                    | My Delegated Tasks - Weekly View    |
      | My Work->My Delegated Tasks->Overdue                                        | My Delegated Tasks - Overdue View   |
      | My Work->My Notifications->Inbox                                            | Notifications - Inbox               |
      | My Work->My Notifications->Sent Items                                       | Notifications - Sent Items          |
      | My Work->My Notifications->Deleted Items                                    | Notifications - Deleted Items       |
      | Group Work->All Alerts                                                      | Search Alerts                       |
      | Group Work->Alerting Subjects                                               | Alerting Subjects                   |
      | Group Work->All Screening Batches                                           | All Screening Batches               |
      | Back Office->Subjects->Customers                                            | Search Subjects                     |
      | Back Office->Subjects->Associated Parties                                   | Search Subjects                     |
      | Back Office->Accounts                                                       | Search Accounts                     |
      | Back Office->Transactions                                                   | Search Transactions                 |
      | Back Office->Cards                                                          | Search Cards                        |
      | Back Office->Events                                                         | Search Events                       |
      | Watchlist Manager->Ad hoc Lookup                                            | Ad hoc Lookup                       |
      | Command And Control->Report Builder                                         | Report Builder                      |
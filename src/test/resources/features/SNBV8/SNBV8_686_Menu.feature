#clean verify -Dcucumber.filter.tags=@SNBV8_686a -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_686
@SNBV8_686a

Feature: SNBV8-686 Add new role - Operations Investigator - Menu Item

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "opsinvestigator"

  Scenario Outline: For asserting Operations Investigator that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<oimenuitem>"
    And I wait here for: "3" seconds
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | oimenuitem                                                                  | title                               |
      | My Work->Home                                                               | Home Page                           |
      | My Work->My Alerts->My Active Alerts                                        | My Alerts - WLM View                |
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
      | Group Work->All Alerts                                                      | Search Alerts - WLM View            |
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
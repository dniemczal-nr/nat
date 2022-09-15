@SNBV8
@SNBV8_686

Feature: SNBV8-686 Add new role - Operations Investigator - Menu Item

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "opsinvestigator"

  @SNBV8_686a
  Scenario Outline: For asserting Operations Investigator that all of the menu items are displayed correctly
    When I am on Main Menu
    Then I open menu item: "<oimenuitem>"
    And I wait here for: "3" seconds

    Examples:
      | oimenuitem                                                                  |
      | My Work->Home                                                               |
      | My Work->My Alerts->My Active Alerts                                        |
      | My Work->My Alerts->Create Alert                                            |
      | My Work->Get Next SP Alert                                                  |
      | My Work->My Tasks->Daily View                                               |
      | My Work->My Tasks->Weekly View                                              |
      | My Work->My Tasks->Overdue                                                  |
      | My Work->My Delegated Tasks->Daily View                                     |
      | My Work->My Delegated Tasks->Weekly View                                    |
      | My Work->My Delegated Tasks->Overdue                                        |
      | My Work->My Notifications->Inbox                                            |
      | My Work->My Notifications->Sent Items                                       |
      | My Work->My Notifications->Deleted Items                                    |
      | Group Work->All Alerts                                                      |
      | Group Work->Alerting Subjects                                               |
      | Group Work->All Screening Batches                                           |
      | Back Office->Subjects->Customers                                            |
      | Back Office->Subjects->Associated Parties                                   |
      | Back Office->Accounts                                                       |
      | Back Office->Transactions                                                   |
      | Back Office->Cards                                                          |
      | Back Office->Events                                                         |
      | Watchlist Manager->Ad hoc Lookup                                            |
      | Command And Control->Report Builder                                         |
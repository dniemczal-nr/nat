@NetReveal
@NetRevealNonSanity
@NetRevealMenuItems

Feature: NetReveal Menu Items test for Admin

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | page                                                                      | title                                      |
      | My Work->Home                                                             | HomePage                                   |
      | My Work->My Notifications->Inbox                                          | Notifications                              |
      | My Work->My Notifications->Sent Items                                     | Notifications                              |
      | Group Work->All Alerts                                                    | Search Alerts                              |
      | Group Work->All Cases                                                     | Search All Cases                           |
      | Group Work->All Minor Groups                                              | Search Minor Groups                        |
      | Back Office->Subjects->Customers                                          | Search Subjects                            |
      | Back Office->Subjects->Associated Parties                                 | Search Subjects                            |
      | Back Office->Subjects->Counterparties                                     | Search Subjects                            |
      | Back Office->Accounts                                                     | Search Accounts                            |
      | Back Office->Transactions                                                 | Search Transactions                        |
      | Back Office->Cards                                                        | Search Cards                               |
      | Dashboards->Customer Risk Dashboard                                       | Customer Risk Dashboard                    |
      | Dashboards->Alert Risk Dashboard                                          | Alerts Dashboard                           |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager              | Configurations                             |
      | Scenario Manager - AML Suspicious Activity->Shared List Management        | AML - Suspicious Activity Configurations   |
      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                         |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                         |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                          |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                          |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                             |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations   |
      | Scenario Manager - Correspondent Banking->Scenario Manager                | Configurations                             |
      | Scenario Manager - Correspondent Banking->Shared List Management          | AML - Correspondent Banking Configurations |
      | Command And Control->Report Builder                                       | Report Builder                             |
#mvn clean verify -Dtags="@NetrevaelISP_BasePlatform" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetrevaelIsp
@NetrevaelISP_BasePlatform
  @Marta

Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "group_delegate"

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                                                                      | title                                         |
      | My Work->Home                                                             | EIM                                           |
      | My Work->My Notifications->Inbox                                          | EIM: Notifications                            |
      | My Work->My Notifications->Sent Items                                     | EIM: Notifications                            |
      | Group Work->All Alerts                                                    | EIM: Search Alerts                            |
      | Group Work->All Cases                                                     | EIM: Search All Cases                         |
      | Group Work->All Minor Groups                                              | EIM: Search Minor Groups                      |
      | Back Office->Subjects->Customers                                          | EIM: Search Subjects                          |
      | Back Office->Subjects->Associated Parties                                 | EIM: Search Subjects                          |
      | Back Office->Subjects->Counterparties                                     | EIM: Search Subjects                          |
      | Back Office->Accounts                                                     | EIM: Search Accounts                          |
      | Back Office->Transactions                                                 | EIM: Search Transactions                      |
      | Back Office->Cards                                                        | EIM: Search Cards                             |
      | Dashboards->Customer Risk Dashboard                                       | EIM: Customer Risk Dashboard                  |
      | Dashboards->Alert Risk Dashboard                                          | EIM: Alerts Dashboard                         |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager              | Configurations                                |
      | Scenario Manager - AML Suspicious Activity->Shared List Management        | AML - Suspicious Activity Configurations      |
      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                            |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                            |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                             |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                             |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                                |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations      |
      | Scenario Manager - Correspondent Banking->Scenario Manager                | Configurations                                |
      | Scenario Manager - Correspondent Banking->Shared List Management          | AML - Correspondent Banking Configurations    |
      | Command And Control->Configuration                                        | Command And Control                           |
      | Command And Control->Export Configuration                                 | Command And Control                           |
      | Command And Control->Import Configuration                                 | Import Configuration                          |
      | Command And Control->Report Builder                                       | Report Builder                                |
      | Administration->Operations->Lock Manager                                  | Lock Manager                                  |
      | Administration->Queuing and Routing->Manage Queues                        | Manage Queues                                 |
      | Administration->Queuing and Routing->Manage Subscribers                   | Manage Subscribers                            |
      | Administration->Queuing and Routing->Manage Workflow Rules                | Manage Rules                                  |
      | Administration->Queuing and Routing->Manage Expressions                   | Manage Expressions                            |
      | Administration->Queuing and Routing->Reload Configuration                 |                                               |
      | Optimization->AML Optimization->Detection Analysis                        |AML Optimization : Detection Analysis          |
      | Optimization->AML Optimization->Scenario Analysis                         |AML Optimization : Scenario Analysis           |
      | Optimization->AML Optimization->Parameter Optimization                    |Parameter Optimization                         |
      | Optimization->AML Optimization->Simulation                                |AML Optimization: Simulation                   |
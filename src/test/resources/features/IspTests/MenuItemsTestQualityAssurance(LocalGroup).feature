#mvn clean verify -Dtags="@NetrevaelISP_BasePlatform" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetrevaelIsp
@NetrevaelISP_BasePlatform
  @Marta

Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "aml_officer"

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                                                                      | title                                         |
      | My Work->Home                                                             | EIM                                           |
      | My Work->My Alerts->My Active Alerts                                      | EIM: My Alerts                                |
      | My Work->My Cases->My Active Cases                                        | EIM: My Cases                                 |
      | My Work->My Cases->Create Case                                            | EIM: Create Case                              |
      | My Work->My Minor Groups->My Minor Groups                                 | EIM: My Minor Groups                          |
      | My Work->My Minor Groups->Create Minor Group                              | EIM: Create Minor Group                       |
      | My Work->My Tasks->Daily View                                             | EIM: My Tasks                                 |
      | My Work->My Tasks->Weekly View                                            | EIM: My Tasks                                 |
      | My Work->My Tasks->Overdue                                                | EIM: My Tasks                                 |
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
      | Command And Control->Configuration                                        | Command And Control                           |
      | Command And Control->Export Configuration                                 | Command And Control                           |
      | Command And Control->Import Configuration                                 | Import Configuration                          |
      | Command And Control->Report Builder                                       | Report Builder                                |
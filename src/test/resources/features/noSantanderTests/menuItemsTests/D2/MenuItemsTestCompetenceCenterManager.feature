#mvn clean verify -Dcucumber.filter.tags="@CompetenceCenterManager" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderBasePlatform
@NetRevealSantanderMenuItems
@NetRevealSantanderMenuItemsD2
@CompetenceCenterManager

Feature: NetReveal Menu Items test for Competence Center Manager

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "isp competence center manager" - ISP

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | page                                                                      | title                                      |
      | My Work->Home                                                             | ISP HomePage                               |
      | My Work->My Alerts->My Active Alerts                                      | EIM: My Alerts                             |
      | My Work->My Alerts->Create Alert                                          | Search EIM User                            |
      | My Work->Get Next Alert                                                   |                                            |
      | My Work->My Cases->My Active Cases                                        | EIM: My Cases                              |
      | My Work->My Cases->Create Case                                            | EIM: Create Case                           |
      | My Work->My Minor Groups->My Minor Groups                                 | EIM: My Minor Groups                       |
      | My Work->My Minor Groups->Create Minor Group                              | EIM: Create Minor Group                    |
      | My Work->My Tasks->Daily View                                             | EIM: My Tasks                              |
      | My Work->My Tasks->Weekly View                                            | EIM: My Tasks                              |
      | My Work->My Tasks->Overdue                                                | EIM: My Tasks                              |
      | My Work->My Delegated Tasks->Daily View                                   | EIM: My Delegated Tasks                    |
      | My Work->My Delegated Tasks->Weekly View                                  | EIM: My Delegated Tasks                    |
      | My Work->My Delegated Tasks->Overdue                                      | EIM: My Delegated Tasks                    |
      | My Work->My Notifications->Inbox                                          | EIM: Notifications                         |
      | My Work->My Notifications->Sent Items                                     | EIM: Notifications                         |
      | Group Work->All Alerts                                                    | EIM: Search Alerts                         |
      | Group Work->All Cases                                                     | EIM: Search All Cases                      |
      | Group Work->All Minor Groups                                              | EIM: Search Minor Groups                   |
      | Back Office->Subjects->Customers                                          | EIM: Search Subjects                       |
      | Back Office->Subjects->Associated Parties                                 | EIM: Search Subjects                       |
      | Back Office->Subjects->Counterparties                                     | EIM: Search Subjects                       |
      | Back Office->Accounts                                                     | EIM: Search Accounts                       |
      | Back Office->Transactions                                                 | EIM: Search Transactions                   |
      | Back Office->Transactions_CB                                              | EIM: Search for Transactions               |
      | Back Office->Cards                                                        | EIM: Search Cards                          |
      | Dashboards->Customer Risk Dashboard                                       | EIM: Customer Risk Dashboard               |
      | Dashboards->Alert Risk Dashboard                                          | EIM: Alerts Dashboard                      |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager              | Configurations                             |
      | Scenario Manager - AML Suspicious Activity->Shared List Management        | AML - Suspicious Activity Configurations   |
      | Scenario Manager - Correspondent Banking->Scenario Manager                | Configurations                             |
      | Scenario Manager - Correspondent Banking->Shared List Management          | AML - Correspondent Banking Configurations |
      | Scenario Manager - CDD->Risk Model Administration->Risk Models            | Risk Model Manager                         |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager                         |
      | Scenario Manager - CDD->Risk Model Administration->Import Risk Model      | Import Risk Model                          |
      | Scenario Manager - CDD->Risk Model Administration->Export Risk Model      | Export Risk Model                          |
      | Scenario Manager - CDD->Scenario Manager                                  | Configurations                             |
      | Scenario Manager - CDD->Shared List Management                            | CDD - Customer Acceptance Configurations   |
      | Command And Control->Configuration                                        | Command And Control                        |
      | Command And Control->Export Configuration                                 | Command And Control                        |
      | Command And Control->Import Configuration                                 | Import Configuration                       |
      | Command And Control->Reload Configuration                                 | ISP HomePage                               |
      | Command And Control->Report Builder                                       | Report Builder                             |
      | Administration->Operations->Lock Manager                                  | Lock Manager                               |
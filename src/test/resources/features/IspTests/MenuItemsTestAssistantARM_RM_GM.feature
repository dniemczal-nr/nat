#mvn clean verify -Dtags="@NetrevaelISP_BasePlatform" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetrevaelIsp
@NetrevaelISP_BasePlatform

Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
    | user                            | page                                                                       | title                                         |
    | relationship_manager            |  My Work->Home                                                             | EIM                                           |
    | relationship_manage             |  My Work->My Alerts->My Active Alerts                                      | EIM: My Alerts                                |
    | relationship_manage             |  My Work->My Alerts->Create Alert                                          | EIM: Create Alert                             |
    | relationship_manage             |  My Work->My Tasks->Daily View                                             | EIM: My Tasks                                 |
    | relationship_manage             |  My Work->My Tasks->Weekly View                                            | EIM: My Tasks                                 |
    | relationship_manage             |  My Work->My Tasks->Overdue                                                | EIM: My Tasks                                 |
    | relationship_manage             |  My Work->My Notifications->Inbox                                          | EIM: Notifications                            |
    | relationship_manage             |  My Work->My Notifications->Sent Items                                     | EIM: Notifications                            |
    | relationship_manage             |  Group Work->All Alerts                                                    | EIM: Search Alerts                            |
    | relationship_manage             |  Back Office->Subjects                                                     | EIM: Search Subjects                          |
    | relationship_manage             | Back Office->Subjects->Customers                                           | EIM: Search Subjects                          |
    | assistant_relationship_manager  | My Work->Home                                                              | EIM                                           |
    | assistant_relationship_manage   | My Work->My Alerts->My Active Alerts                                       | EIM: My Alerts                                |
    | assistant_relationship_manage   | My Work->My Alerts->Create Alert                                           | EIM: Create Alert                             |
    | assistant_relationship_manage   | My Work->My Tasks->Daily View                                              | EIM: My Tasks                                 |
    | assistant_relationship_manage   | My Work->My Tasks->Weekly View                                             | EIM: My Tasks                                 |
    | assistant_relationship_manage   | My Work->My Tasks->Overdue                                                 | EIM: My Tasks                                 |
    | assistant_relationship_manage   | My Work->My Notifications->Inbox                                           | EIM: Notifications                            |
    | assistant_relationship_manage   | My Work->My Notifications->Sent Items                                      | EIM: Notifications                            |
    | assistant_relationship_manage   | Group Work->All Alerts                                                     | EIM: Search Alerts                            |
    | assistant_relationship_manage   | Back Office->Subjects                                                      | EIM: Search Subjects                          |
    | assistant_relationship_manage   | Back Office->Subjects->Customers                                           | EIM: Search Subjects                          |
    | general_manager                 | My Work->Home                                                              | EIM                                           |
    | general_manager                 | My Work->My Alerts->My Active Alerts                                       | EIM: My Alerts                                |
    | general_manager                 | My Work->My Alerts->Create Alert                                           | EIM: Create Alert                             |
    | general_manager                 | My Work->My Tasks->Daily View                                              | EIM: My Tasks                                 |
    | general_manager                 | My Work->My Tasks->Weekly View                                             | EIM: My Tasks                                 |
    | general_manager                 | My Work->My Tasks->Overdue                                                 | EIM: My Tasks                                 |
    | general_manager                 | My Work->My Notifications->Inbox                                           | EIM: Notifications                            |
    | general_manager                 | My Work->My Notifications->Sent Items                                      | EIM: Notifications                            |
    | general_manager                 | Group Work->All Alerts                                                     | EIM: Search Alerts                            |
    | general_manager                 | Back Office->Subjects                                                      | EIM: Search Subjects                          |
    | general_manager                 | Back Office->Subjects->Customers                                           | EIM: Search Subjects                          |
#mvn clean verify -Dtags="@NetrevaelISP_BasePlatform" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetrevaelIsp
@NetrevaelISP_BasePlatform
  @Marta2

Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "assistant_relationship_manager"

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
      | My Work->My Alerts->Create Alert                                          | EIM: Create Alert                             |
      | My Work->My Tasks->Daily View                                             | EIM: My Tasks                                 |
      | My Work->My Tasks->Weekly View                                            | EIM: My Tasks                                 |
      | My Work->My Tasks->Overdue                                                | EIM: My Tasks                                 |
      | My Work->My Notifications->Inbox                                          | EIM: Notifications                            |
      | My Work->My Notifications->Sent Items                                     | EIM: Notifications                            |
      | Group Work->All Alerts                                                    | EIM: Search Alerts                            |
      | Back Office->Subjects                                                     | EIM: Search Subjects                          |
      | Back Office->Subjects->Customers                                          | EIM: Search Subjects                          |
#mvn clean verify -Dtags="@Manager" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspBasePlatform
@NetRevealIspMenuItems
@Manager

Feature: NetReveal Menu Items test for AssistantRM/RM/GM

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "<user>" - ISP
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | user                           | page                                      | title                   |

      # relationship_manager
      | isp relationship manager       | My Work->Home                             | ISP HomePage            |
      | isp relationship manager       | My Work->My Alerts->My Active Alerts      | EIM: My Alerts          |
      | isp relationship manager       | My Work->My Alerts->Create Alert          | EIM: Create Alert       |
      #| isp relationship manager           | My Work->Get Next Alert               |                          |
      | isp relationship manager       | My Work->My Tasks->Daily View             | EIM: My Tasks           |
      | isp relationship manager       | My Work->My Tasks->Weekly View            | EIM: My Tasks           |
      | relationship managerager       | My Work->My Tasks->Overdue                | EIM: My Tasks           |
      | isp relationship manager       | My Work->My Delegated Tasks->Daily View   | EIM: My Delegated Tasks |
      | isp relationship manager       | My Work->My Delegated Tasks->Weekly View  | EIM: My Delegated Tasks |
      | isp relationship manager       | My Work->My Delegated Tasks->Overdue      | EIM: My Delegated Tasks |
      | isp relationship manager       | My Work->My Notifications->Inbox          | EIM: Notifications      |
      | isp relationship manager       | My Work->My Notifications->Sent Items     | EIM: Notifications      |
      | isp relationship manager       | Group Work->All Alerts                    | EIM: Search Alerts      |
      | isp relationship manager       | Back Office->Subjects                     | EIM: Search Subjects    |
      | isp relationship manager       | Back Office->Subjects->Customers          | EIM: Search Subjects    |
      | isp relationship manager       | Back Office->Subjects->Associated Parties | EIM: Search Subjects    |
      | isp relationship manager       | Back Office->Subjects->Counterparties     | EIM: Search Subjects    |
      #| relationship_manager           | Back Office->Accounts                 | EIM: Search Accounts     |
      #| relationship_manager           | Back Office->Transactions             | EIM: Search Transactions |
      #| relationship_manager           | Back Office->Cards                    | EIM: Search Cards        |

      # assistant relationship manager
      | assistant relationship manager | My Work->Home                             | ISP HomePage            |
      | assistant relationship manager | My Work->My Alerts->My Active Alerts      | EIM: My Alerts          |
      | assistant relationship manager | My Work->My Alerts->Create Alert          | EIM: Create Alert       |
      #| assistant relationship manager | My Work->Get Next Alert               |                          |
      | assistant relationship manager | My Work->My Tasks->Daily View             | EIM: My Tasks           |
      | assistant relationship manager | My Work->My Tasks->Weekly View            | EIM: My Tasks           |
      | assistant relationship manager | My Work->My Tasks->Overdue                | EIM: My Tasks           |
      | assistant relationship manager | My Work->My Delegated Tasks->Daily View   | EIM: My Delegated Tasks |
      | assistant relationship manager | My Work->My Delegated Tasks->Weekly View  | EIM: My Delegated Tasks |
      | assistant relationship manager | My Work->My Delegated Tasks->Overdue      | EIM: My Delegated Tasks |
      | assistant relationship manager | My Work->My Notifications->Inbox          | EIM: Notifications      |
      | assistant relationship manager | My Work->My Notifications->Sent Items     | EIM: Notifications      |
      | assistant relationship manager | Group Work->All Alerts                    | EIM: Search Alerts      |
      | assistant relationship manager | Back Office->Subjects                     | EIM: Search Subjects    |
      | assistant relationship manager | Back Office->Subjects->Customers          | EIM: Search Subjects    |
      | assistant relationship manager | Back Office->Subjects->Associated Parties | EIM: Search Subjects    |
      | assistant relationship manager | Back Office->Subjects->Counterparties     | EIM: Search Subjects    |
      #| assistant relationship manager           | Back Office->Accounts                 | EIM: Search Accounts     |
      #| assistant relationship manager           | Back Office->Transactions             | EIM: Search Transactions |
      #| assistant relationship manager           | Back Office->Cards                    | EIM: Search Cards        |

      # isp general manager
      | isp general manager            | My Work->Home                             | ISP HomePage            |
      | isp general manager            | My Work->My Alerts->My Active Alerts      | EIM: My Alerts          |
      | isp general manager            | My Work->My Alerts->Create Alert          | EIM: Create Alert       |
      #| isp general manager                | My Work->Get Next Alert               |                          |
      | isp general manager            | My Work->My Tasks->Daily View             | EIM: My Tasks           |
      | isp general manager            | My Work->My Tasks->Weekly View            | EIM: My Tasks           |
      | isp general manager            | My Work->My Tasks->Overdue                | EIM: My Tasks           |
      | isp general manager            | My Work->My Delegated Tasks->Daily View   | EIM: My Delegated Tasks |
      | isp general manager            | My Work->My Delegated Tasks->Weekly View  | EIM: My Delegated Tasks |
      | isp general manager            | My Work->My Delegated Tasks->Overdue      | EIM: My Delegated Tasks |
      | isp general manager            | My Work->My Notifications->Inbox          | EIM: Notifications      |
      | isp general manager            | My Work->My Notifications->Sent Items     | EIM: Notifications      |
      | isp general manager            | Group Work->All Alerts                    | EIM: Search Alerts      |
      | isp general manager            | Back Office->Subjects                     | EIM: Search Subjects    |
      | isp general manager            | Back Office->Subjects->Customers          | EIM: Search Subjects    |
      | isp general manager            | Back Office->Subjects->Associated Parties | EIM: Search Subjects    |
      | isp general manager            | Back Office->Subjects->Counterparties     | EIM: Search Subjects    |
      #| isp general manager           | Back Office->Accounts                 | EIM: Search Accounts     |
      #| isp general manager           | Back Office->Transactions             | EIM: Search Transactions |
      #| isp general manager           | Back Office->Cards                    | EIM: Search Cards        |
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
    And I log out using browser

    Examples:
      | user                           | page                                      | title                   |

      # relationship_manager
      | relationship_manager           | My Work->Home                             | ISP HomePage            |
      | relationship_manager           | My Work->My Alerts->My Active Alerts      | EIM: My Alerts          |
      | relationship_manager           | My Work->My Alerts->Create Alert          | EIM: Create Alert       |
      #| relationship_manager           | My Work->Get Next Alert               |                          |
      | relationship_manager           | My Work->My Tasks->Daily View             | EIM: My Tasks           |
      | relationship_manager           | My Work->My Tasks->Weekly View            | EIM: My Tasks           |
      | relationship_manager           | My Work->My Tasks->Overdue                | EIM: My Tasks           |
      | relationship_manager           | My Work->My Delegated Tasks->Daily View   | EIM: My Delegated Tasks |
      | relationship_manager           | My Work->My Delegated Tasks->Weekly View  | EIM: My Delegated Tasks |
      | relationship_manager           | My Work->My Delegated Tasks->Overdue      | EIM: My Delegated Tasks |
      | relationship_manager           | My Work->My Notifications->Inbox          | EIM: Notifications      |
      | relationship_manager           | My Work->My Notifications->Sent Items     | EIM: Notifications      |
      | relationship_manager           | Group Work->All Alerts                    | EIM: Search Alerts      |
      | relationship_manager           | Back Office->Subjects                     | EIM: Search Subjects    |
      | relationship_manager           | Back Office->Subjects->Customers          | EIM: Search Subjects    |
      | relationship_manager           | Back Office->Subjects->Associated Parties | EIM: Search Subjects    |
      | relationship_manager           | Back Office->Subjects->Counterparties     | EIM: Search Subjects    |
      #| relationship_manager           | Back Office->Accounts                 | EIM: Search Accounts     |
      #| relationship_manager           | Back Office->Transactions             | EIM: Search Transactions |
      #| relationship_manager           | Back Office->Cards                    | EIM: Search Cards        |

      # assistant_relationship_manager
      | assistant_relationship_manager | My Work->Home                             | ISP HomePage            |
      | assistant_relationship_manager | My Work->My Alerts->My Active Alerts      | EIM: My Alerts          |
      | assistant_relationship_manager | My Work->My Alerts->Create Alert          | EIM: Create Alert       |
      #| assistant_relationship_manager | My Work->Get Next Alert               |                          |
      | assistant_relationship_manager | My Work->My Tasks->Daily View             | EIM: My Tasks           |
      | assistant_relationship_manager | My Work->My Tasks->Weekly View            | EIM: My Tasks           |
      | assistant_relationship_manager | My Work->My Tasks->Overdue                | EIM: My Tasks           |
      | assistant_relationship_manager | My Work->My Delegated Tasks->Daily View   | EIM: My Delegated Tasks |
      | assistant_relationship_manager | My Work->My Delegated Tasks->Weekly View  | EIM: My Delegated Tasks |
      | assistant_relationship_manager | My Work->My Delegated Tasks->Overdue      | EIM: My Delegated Tasks |
      | assistant_relationship_manager | My Work->My Notifications->Inbox          | EIM: Notifications      |
      | assistant_relationship_manager | My Work->My Notifications->Sent Items     | EIM: Notifications      |
      | assistant_relationship_manager | Group Work->All Alerts                    | EIM: Search Alerts      |
      | assistant_relationship_manager | Back Office->Subjects                     | EIM: Search Subjects    |
      | assistant_relationship_manager | Back Office->Subjects->Customers          | EIM: Search Subjects    |
      | assistant_relationship_manager | Back Office->Subjects->Associated Parties | EIM: Search Subjects    |
      | assistant_relationship_manager | Back Office->Subjects->Counterparties     | EIM: Search Subjects    |
      #| assistant_relationship_manager           | Back Office->Accounts                 | EIM: Search Accounts     |
      #| assistant_relationship_manager           | Back Office->Transactions             | EIM: Search Transactions |
      #| assistant_relationship_manager           | Back Office->Cards                    | EIM: Search Cards        |

      # general_manager
      | general_manager                | My Work->Home                             | ISP HomePage            |
      | general_manager                | My Work->My Alerts->My Active Alerts      | EIM: My Alerts          |
      | general_manager                | My Work->My Alerts->Create Alert          | EIM: Create Alert       |
      #| general_manager                | My Work->Get Next Alert               |                          |
      | general_manager                | My Work->My Tasks->Daily View             | EIM: My Tasks           |
      | general_manager                | My Work->My Tasks->Weekly View            | EIM: My Tasks           |
      | general_manager                | My Work->My Tasks->Overdue                | EIM: My Tasks           |
      | general_manager                | My Work->My Delegated Tasks->Daily View   | EIM: My Delegated Tasks |
      | general_manager                | My Work->My Delegated Tasks->Weekly View  | EIM: My Delegated Tasks |
      | general_manager                | My Work->My Delegated Tasks->Overdue      | EIM: My Delegated Tasks |
      | general_manager                | My Work->My Notifications->Inbox          | EIM: Notifications      |
      | general_manager                | My Work->My Notifications->Sent Items     | EIM: Notifications      |
      | general_manager                | Group Work->All Alerts                    | EIM: Search Alerts      |
      | general_manager                | Back Office->Subjects                     | EIM: Search Subjects    |
      | general_manager                | Back Office->Subjects->Customers          | EIM: Search Subjects    |
      | general_manager                | Back Office->Subjects->Associated Parties | EIM: Search Subjects    |
      | general_manager                | Back Office->Subjects->Counterparties     | EIM: Search Subjects    |
      #| general_manager           | Back Office->Accounts                 | EIM: Search Accounts     |
      #| general_manager           | Back Office->Transactions             | EIM: Search Transactions |
      #| general_manager           | Back Office->Cards                    | EIM: Search Cards        |
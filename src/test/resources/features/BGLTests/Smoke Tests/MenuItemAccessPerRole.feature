#mvn clean verify -Dtags="@MenuItemAccessPerRole" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  #todo: lw0: verify menu items and complete scenario DEL-02 2.2.1

@MenuItemAccessPerRole

Feature: Menu items access per role

  Background:
    Given I open NetReveal Environment

  @MenuItemAccessPerRoleL1Analyst
  Scenario Outline: Menu Item Access for L1 Analyst
    When I log into NetReveal as "l1_analyst_rpb"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                                      | title              |
      | Home Page                                 | Homepage           |
      | Change Password                           | BGL                |
      | My Work->Home                             | Homepage           |
      | My Work->My Alerts->My Active Alerts      | My Alerts          |
      | My Work->My Alerts->Create Alert          | Create Alert       |
      | My Work->Get Next Alert L1                | Create Alert       |
      | My Work->My Tasks->Daily View             | My Tasks           |
      | My Work->My Tasks->Weekly View            | My Tasks           |
      | My Work->My Tasks->Overdue                | My Tasks           |
      | My Work->My Delegated Tasks->Daily View   | My Delegated Tasks |
      | My Work->My Delegated Tasks->Weekly View  | My Delegated Tasks |
      | My Work->My Delegated Tasks->Overdue      | My Delegated Tasks |
      | My Work->My Notifications->Inbox          | Notifications      |
      | My Work->My Notifications->Sent Items     | Notifications      |
      | My Work->My Notifications->Deleted Items  | Notifications      |
      | Group Work->All Alerts                    | Search Alerts      |
      | Group Work->All Cases                     | Search All Cases   |
      | Back Office->Subjects                     | Search Subjects    |
      | Back Office->Subjects->Customers          | Search Subjects    |
      | Back Office->Subjects->Associated Parties | Search Subjects    |
      | Back Office->Subjects->Counterparties     | Search Subjects    |

  @MenuItemAccessPerRoleL1Supervisor
  Scenario Outline: Menu Item Access for L1 Supervisor
    When I log into NetReveal as "l1_supervisor_rpb"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page            | title    |
      | Home Page       | Homepage |
      | Change Password | BGL      |

  Scenario Outline: Menu Item Access for L1 QA Reviewer
    When I log into NetReveal as "l1_quality_reviewer_rpb"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page            | title    |
      | Home Page       | Homepage |
      | Change Password | BGL      |

  Scenario Outline: Menu Item Access for L1 Support
    When I log into NetReveal as "l1_support_rpb"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page            | title    |
      | Home Page       | Homepage |
      | Change Password | BGL      |

  Scenario Outline: Menu Item Access for L2 Investigator
    When I log into NetReveal as "l2_investigator"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page            | title    |
      | Home Page       | Homepage |
      | Change Password | BGL      |

  Scenario Outline: Menu Item Access for L2 Senior Investigator
    When I log into NetReveal as "l2_senior_investigator"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page            | title    |
      | Home Page       | Homepage |
      | Change Password | BGL      |



#mvn clean verify -Dtags="@MenuCheckForL1Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL1Profiles
@MenuCheckForProfiles
@BGL
@BGLN
@EBE000407-204

Feature: Menu Check For L1 Profiles

  Background:
    Given I open NetReveal Environment

  @MenuCheckForL1Profiles_L1Analyst
  Scenario Outline: Menu Check For L1 Analyst
    When I log into NetReveal as "l1_analyst_rpb"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                         | title            |
      | Dashboards->Alerts Dashboard | Alerts Dashboard |

  @MenuCheckForL1Profiles_L1Supervisor
  Scenario Outline: Menu Check For L1 Analyst
    When I log into NetReveal as "l1_supervisor_rpb"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                         | title            |
      | Dashboards->Alerts Dashboard | Alerts Dashboard |

  @MenuCheckForL1Profiles_L1Support
  Scenario Outline: Menu Check For L1 Analyst
    When I log into NetReveal as "l1_support_rpb"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                         | title            |
      | Dashboards->Alerts Dashboard | Alerts Dashboard |

  @MenuCheckForL1Profiles_L1QA
  Scenario Outline: Menu Check For L1 Analyst
    When I log into NetReveal as "l1_quality_reviewer_rpb"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                         | title            |
      | Dashboards->Alerts Dashboard | Alerts Dashboard |


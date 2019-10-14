#mvn clean verify -Dtags="@MenuCheckForL1Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL1Profiles
@MenuCheckForProfiles
@BGL
@BGLN
@EBE000407-204

Feature: Menu Check For L1 Profiles

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Menu Check For L1
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out

    @MenuCheckForL1Profiles_L1Analyst
    Examples:
      | user           | page                         | title            |
      | l1_analyst_rpb | Dashboards->Alerts Dashboard | Alerts Dashboard |

    @MenuCheckForL1Profiles_L1Supervisor
    Examples:
      | user              | page                         | title            |
      | l1_supervisor_rpb | Dashboards->Alerts Dashboard | Alerts Dashboard |

    @MenuCheckForL1Profiles_L1Support
    Examples:
      | user           | page                         | title            |
      | l1_support_rpb | Dashboards->Alerts Dashboard | Alerts Dashboard |

    @MenuCheckForL1Profiles_L1QA
    Examples:
      | user                    | page                         | title            |
      | l1_quality_reviewer_rpb | Dashboards->Alerts Dashboard | Alerts Dashboard |


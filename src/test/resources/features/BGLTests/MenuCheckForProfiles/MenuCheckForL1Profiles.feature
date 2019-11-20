#mvn clean verify -Dtags="@MenuCheckForL1Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL1Profiles
@MenuCheckForProfiles
@BGL
@BGLN
@EBE000407-204
@ok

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
      | user                            | page                         | title            |
      | demo l1 analyst commercial      | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 analyst merchant        | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 analyst private banking | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 analyst retail banking  | Dashboards->Alerts Dashboard | Alerts Dashboard |

    @MenuCheckForL1Profiles_L1Supervisor
    Examples:
      | user                               | page                         | title            |
      | demo l1 supervisor commercial      | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 supervisor merchant        | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 supervisor private banking | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 supervisor retail banking  | Dashboards->Alerts Dashboard | Alerts Dashboard |

    @MenuCheckForL1Profiles_L1Support
    Examples:
      | user                            | page                         | title            |
      | demo l1 support commercial      | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 support merchant        | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 support private banking | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 support retail banking  | Dashboards->Alerts Dashboard | Alerts Dashboard |

    @MenuCheckForL1Profiles_L1QA
    Examples:
      | user                                | page                         | title            |
      | demo l1 qa reviewer commercial      | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 qa reviewer merchant        | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 qa reviewer private banking | Dashboards->Alerts Dashboard | Alerts Dashboard |
      | demo l1 qa reviewer retail banking  | Dashboards->Alerts Dashboard | Alerts Dashboard |


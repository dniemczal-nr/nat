#mvn clean verify -Dtags="@MenuCheckForL2Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL2Profiles
@MenuCheckForProfiles
@BGL
@BGLN

Feature: Menu Check For L2 Profiles

  Background:
    Given I open NetReveal Environment

  @EBE000407-205
    @MenuCheckForL2Profiles_L2Investigator
  Scenario Outline: Menu Check For L2 Investigator
    When I log into NetReveal as "l2_investigator"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                            | title            |
      | Back Office->Exempted customer  | BGL              |
      | Back Office->Exempted accounts  | BGL              |
      | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | Dashboards->Detection Dashboard | BGL              |

  @EBE000407-205
    @MenuCheckForL2Profiles_L2SeniorInvestigator
  Scenario Outline: Menu Check For L2 Senior Investigator
    When I log into NetReveal as "l2_senior_investigator"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                            | title            |
      | Back Office->Exempted customer  | BGL              |
      | Back Office->Exempted accounts  | BGL              |
      | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | Dashboards->Detection Dashboard | BGL              |

  @EBE000407-207
    @MenuCheckForL2Profiles_L2Support
  Scenario Outline: Menu Check For L2 Support
    When I log into NetReveal as "l2_support"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                            | title            |
      | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | Dashboards->Detection Dashboard | BGL              |

  @EBE000407-209
    @MenuCheckForL2Profiles_L3Investigator
  Scenario Outline: Menu Check For L3 Investigator
    When I log into NetReveal as "l3_investigator"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                            | title            |
      | Back Office->Exempted customer  | BGL              |
      | Back Office->Exempted accounts  | BGL              |
      | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | Dashboards->Detection Dashboard | BGL              |

  @EBE000407-209
    @MenuCheckForL2Profiles_L3SeniorInvestigator
  Scenario Outline: Menu Check For L3 Senior Investigator
    When I log into NetReveal as "l3_senior_investigator"
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out
    Examples:
      | page                            | title            |
      | Back Office->Exempted customer  | BGL              |
      | Back Office->Exempted accounts  | BGL              |
      | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | Dashboards->Detection Dashboard | BGL              |






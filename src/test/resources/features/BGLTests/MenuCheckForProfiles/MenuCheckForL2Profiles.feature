#mvn clean verify -Dtags="@MenuCheckForL2Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL2Profiles
@MenuCheckForProfiles
@BGL
@BGLN

Feature: Menu Check For L2 Profiles

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Menu Check For L2 Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out

    @EBE000407-205
    @MenuCheckForL2Profiles_L2Investigator
    Examples:
      | user            | page                            | title            |
      | l2_investigator | Back Office->Exempted customer  | BGL              |
      | l2_investigator | Back Office->Exempted accounts  | BGL              |
      | l2_investigator | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | l2_investigator | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | l2_investigator | Dashboards->Detection Dashboard | BGL              |

    @EBE000407-205
    @MenuCheckForL2Profiles_L2SeniorInvestigator
    Examples:
      | user                   | page                            | title            |
      | l2_senior_investigator | Back Office->Exempted customer  | BGL              |
      | l2_senior_investigator | Back Office->Exempted accounts  | BGL              |
      | l2_senior_investigator | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | l2_senior_investigator | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | l2_senior_investigator | Dashboards->Detection Dashboard | BGL              |

    @EBE000407-207
    @MenuCheckForL2Profiles_L2Support
    Examples:
      | user       | page                            | title            |
      | l2_support | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | l2_support | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | l2_support | Dashboards->Detection Dashboard | BGL              |






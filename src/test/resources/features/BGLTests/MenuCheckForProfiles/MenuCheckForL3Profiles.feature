#mvn clean verify -Dtags="@MenuCheckForL3Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL3Profiles
@MenuCheckForProfiles
@BGL
@BGLN

Feature: Menu Check For L3 Profiles

  Background:
    Given I open NetReveal Environment


  Scenario Outline: Menu Check For L3 Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"
    And I am on Main Menu
    And I am logging out

    @EBE000407-209
    @MenuCheckForL3Profiles_L3Investigator
    Examples:
      | user            | page                            | title            |
      | l3_investigator | Back Office->Exempted customer  | BGL              |
      | l3_investigator | Back Office->Exempted accounts  | BGL              |
      | l3_investigator | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | l3_investigator | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | l3_investigator | Dashboards->Detection Dashboard | BGL              |

    @EBE000407-209
    @MenuCheckForL3Profiles_L3SeniorInvestigator
    Examples:
      | user                   | page                            | title            |
      | l3_senior_investigator | Back Office->Exempted customer  | BGL              |
      | l3_senior_investigator | Back Office->Exempted accounts  | BGL              |
      | l3_senior_investigator | Dashboards->Alerts Dashboard    | Alerts Dashboard |
      | l3_senior_investigator | Dashboards->Cases Dashboard     | Cases Dashboard  |
      | l3_senior_investigator | Dashboards->Detection Dashboard | BGL              |
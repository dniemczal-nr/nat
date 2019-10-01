#mvn clean verify -Dtags="@MenuCheckForL3Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL3Profiles
@MenuCheckForProfiles
@BGL
@BGLN

Feature: Menu Check For L3 Profiles

  Background:
    Given I open NetReveal Environment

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
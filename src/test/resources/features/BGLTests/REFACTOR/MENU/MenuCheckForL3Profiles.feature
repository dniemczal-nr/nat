#mvn clean verify -Dtags="@MenuCheckForL3Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL3Profiles
@MenuCheckForProfiles
@BGL
@MENU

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
      | user                                | page                            | title               |
      | demo l3 investigator commercial     | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 investigator commercial     | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 investigator commercial     | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 investigator commercial     | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 investigator commercial     | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l3 investigator employee       | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 investigator employee       | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 investigator employee       | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 investigator employee       | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 investigator employee       | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l3 investigator merchant       | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 investigator merchant       | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 investigator merchant        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 investigator merchant        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 investigator merchant        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l3 investigator private banking | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 investigator private banking | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 investigator private banking | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 investigator private banking | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 investigator private banking | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l3 investigator retail banking  | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 investigator retail banking  | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 investigator retail banking  | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 investigator retail banking  | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 investigator retail banking  | Dashboards->Detection Dashboard | Detection Dashboard |

    @EBE000407-209
    @MenuCheckForL3Profiles_L3SeniorInvestigator
    Examples:
      | user                                        | page                            | title               |
      | demo l3 senior investigator commercial      | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 senior investigator commercial      | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 senior investigator commercial      | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 senior investigator commercial      | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 senior investigator commercial      | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l3 senior investigator employee        | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 senior investigator employee        | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 senior investigator employee        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 senior investigator employee        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 senior investigator employee        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l3 senior investigator merchant        | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 senior investigator merchant        | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 senior investigator merchant        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 senior investigator merchant        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 senior investigator merchant        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l3 senior investigator private banking | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 senior investigator private banking | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 senior investigator private banking | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 senior investigator private banking | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 senior investigator private banking | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l3 senior investigator retail banking  | Back Office->Exempted Customers | Exempted Customers  |
      | demo l3 senior investigator retail banking  | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l3 senior investigator retail banking  | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l3 senior investigator retail banking  | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l3 senior investigator retail banking  | Dashboards->Detection Dashboard | Detection Dashboard |

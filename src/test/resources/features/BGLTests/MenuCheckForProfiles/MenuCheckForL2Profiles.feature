#mvn clean verify -Dtags="@MenuCheckForL2Profiles" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForL2Profiles
@MenuCheckForProfiles
@BGL
@BGLN
@ok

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
      | user                                 | page                            | title               |
      | demo l2 investigator commercial      | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 investigator commercial      | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 investigator commercial      | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 investigator commercial      | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 investigator commercial      | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 investigator employee        | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 investigator employee        | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 investigator employee        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 investigator employee        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 investigator employee        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 investigator merchant        | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 investigator merchant        | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 investigator merchant        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 investigator merchant        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 investigator merchant        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 investigator private banking | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 investigator private banking | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 investigator private banking | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 investigator private banking | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 investigator private banking | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 investigator retail banking  | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 investigator retail banking  | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 investigator retail banking  | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 investigator retail banking  | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 investigator retail banking  | Dashboards->Detection Dashboard | Detection Dashboard |

    @EBE000407-205
    @MenuCheckForL2Profiles_L2SeniorInvestigator
    Examples:
      | user                                        | page                            | title               |
      | demo l2 senior investigator commercial      | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 senior investigator commercial      | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 senior investigator commercial      | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 senior investigator commercial      | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 senior investigator commercial      | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 senior investigator employee        | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 senior investigator employee        | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 senior investigator employee        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 senior investigator employee        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 senior investigator employee        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 senior investigator merchant        | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 senior investigator merchant        | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 senior investigator merchant        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 senior investigator merchant        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 senior investigator merchant        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 senior investigator private banking | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 senior investigator private banking | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 senior investigator private banking | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 senior investigator private banking | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 senior investigator private banking | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 senior investigator retail banking  | Back Office->Exempted Customers | Exempted Customers  |
      | demo l2 senior investigator retail banking  | Back Office->Exempted Accounts  | Exempted Accounts   |
      | demo l2 senior investigator retail banking  | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 senior investigator retail banking  | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 senior investigator retail banking  | Dashboards->Detection Dashboard | Detection Dashboard |

    @EBE000407-207
    @MenuCheckForL2Profiles_L2Support
    Examples:
      | user                            | page                            | title               |
      | demo l2 support commercial      | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 support commercial      | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 support commercial      | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 support employee        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 support employee        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 support employee        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 support merchant        | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 support merchant        | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 support merchant        | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 support private banking | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 support private banking | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 support private banking | Dashboards->Detection Dashboard | Detection Dashboard |
      | demo l2 support retail baning   | Dashboards->Alerts Dashboard    | Alerts Dashboard    |
      | demo l2 support retail baning   | Dashboards->Cases Dashboard     | Cases Dashboard     |
      | demo l2 support retail baning   | Dashboards->Detection Dashboard | Detection Dashboard |

    @EBE000407-208
    @MenuCheckForL2Profiles_EncoderUarOtherDepartment
    Examples:
      | user                                         | page                                     | title               |
      | demo encoder uar other department commercial | My Work->Home                            | Homepage            |
      | demo encoder uar other department commercial | My Work->My Alerts->Create Level 2 Alert | Create Alert        |
      | demo encoder uar other department commercial | Back Office->Subjects->Customers         | Search Transactions |
      | demo encoder uar other department commercial | Back Office->Subjects->Connected Parties | Search Transactions |
      | demo encoder uar other department commercial | Back Office->Subjects->Counterparties    | Search Transactions |
      | demo encoder uar other department commercial | Back Office->Accounts                    | Accounts            |
      | demo encoder uar other department commercial | Back Office->Transactions                | Search Transactions |
      | demo encoder uar other department commercial | Back Office->Exempted Customers          | Exempted Customers  |
      | demo encoder uar other department commercial | Back Office->Exempted Accounts           | Exempted Accounts   |
    #todo: users and menuitems






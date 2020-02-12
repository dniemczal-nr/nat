#mvn clean verify -Dtags="@AllAlertsScreenOrgunitCriteriaCheckCCAccess" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AllAlertsScreenOrgunitCriteriaCheckCCAccess
@BGL
@SCREENS
@EBE000407-394

Feature: Screens All Alerts orgunit criteria check for all users
  Description: Check organizational unit criteria and perform search on the criteria for users that has an access to C&C

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check organizational unit criteria and perform search on the criteria for user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I am on "all alerts" page and I assert that "org unit" dropdown contains only options:
      | <orgunit> |
      | Shared    |
      |           |
    And I am providing and submitting a search criteria on All Alerts:
      | field    | value     |
      | org unit | <orgunit> |
    Then I am on "all alerts" page and I assert that matching alerts properties are correct:
      | org unit | <orgunit> |
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                                        | orgunit         |
      | demo l1 supervisor commercial               | Commercial      |
      | demo l1 supervisor merchant                 | Merchant        |
      | demo l1 supervisor retail banking           | Retail Banking  |
      | demo l1 supervisor private banking          | Private Banking |
      | demo l1 support commercial                  | Commercial      |
      | demo l1 support merchant                    | Merchant        |
      | demo l1 support retail banking              | Retail Banking  |
      | demo l1 support private banking             | Private Banking |
      | demo l2 senior investigator commercial      | Commercial      |
      | demo l2 senior investigator merchant        | Merchant        |
      | demo l2 senior investigator retail banking  | Retail Banking  |
      | demo l2 senior investigator private banking | Private Banking |
      | demo l2 senior investigator employee        | Employees       |
      | demo l2 support commercial                  | Commercial      |
      | demo l2 support merchant                    | Merchant        |
      | demo l2 support retail banking              | Retail Banking  |
      | demo l2 support private banking             | Private Banking |
      | demo l2 support employee                    | Employees       |
      | demo l3 investigator commercial             | Commercial      |
      | demo l3 investigator merchant               | Merchant        |
      | demo l3 investigator retail banking         | Retail Banking  |
      | demo l3 investigator private banking        | Private Banking |
      | demo l3 investigator employee               | Employees       |
      | demo l3 senior investigator commercial      | Commercial      |
      | demo l3 senior investigator merchant        | Merchant        |
      | demo l3 senior investigator retail banking  | Retail Banking  |
      | demo l3 senior investigator private banking | Private Banking |
      | demo l3 senior investigator employee        | Employees       |




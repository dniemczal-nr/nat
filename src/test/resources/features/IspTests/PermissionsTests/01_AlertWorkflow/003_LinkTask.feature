#mvn clean verify -Dtags="@LinkTaskToAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@LinkTaskToAlert
@Ignore

Feature: Permissions - 003 - Alert - Link Task

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Link task to Alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I navigate to "Task" tab on Alert Details Page
    And I access first Task by clicking Task description on Alert Details Page
    And I navigate to "Linked To Alert" Tab in Task Tab on Alert Details Page
    And I link another Alert to Task on Alert Details Page
    Then I assert that selected Task is linked on Alert Details Page

    Examples:
      | user  |
      | admin |
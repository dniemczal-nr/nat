#mvn clean verify -Dtags="@EBE000407-67" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-67
@BGL
@FORTIS_CLONE
@WORKFLOWS

Feature: Case - Alert navigation check - EBE000407-67
  Description: Steps to reproduce issue:
  Log in as admin
  go to  case for example BN_004
  go to alert linked to this case
  click somewhere , for example add analysis
  go to  Main Menu - All Cases
  You should get error message

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-67 Check navigation through cases and linked alerts
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I select the first case from the all cases list
    And I am on Case Details page and select the first alert from Related Alerts tab
    And I am on Alert Details Page and I put some text into Analysis section
    Then I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I am on All Cases page
    And I assert that the title of the page contains: "Search All Cases"
    Then I am on Main Menu
    And I am logging out
#mvn clean verify -Dtags="@EBE000407-90" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-90
@BGL
@MENU
@FORTIS_CLONE
@todo
  #todo: lw0: sprawdzić i poprawić

Feature: EBE000407-90
  Description: User Administration Group must have a permission to:
  manager user sessions via access to Administration–> Session Management menu
  unlock entities via access to Administration --> Operations --> Lock Manager

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-90 Check does user administrator has access to correct menu
    When I log into NetReveal as "demo user administrator"
    And I am on Main Menu
    And I open menu item: "Administration->Session Management->Active Sessions"
    Then I assert that the title of the page contains: "Active Sessions"
    When I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    Then I assert that the title of the page contains: "Lock Manager"
    And I am on Main Menu
    And I am logging out

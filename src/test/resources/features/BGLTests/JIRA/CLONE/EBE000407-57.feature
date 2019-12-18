#mvn clean verify -Dtags="@EBE000407-57" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-57
@BGL
@FORTIS_CLONE
@MENU
@todo
  #todo: wkow: to verify

Feature: EIM Investigator UI Guide availability for investigators
  Check if EIM Investigator UI Guide is available for investigators

  Background:
    Given I open NetReveal Environment

  Scenario: Check if EIM Investigator UI Guide is available for L2 Investigator
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "Help->EIM Investigator UI Guide"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out

  Scenario: Check if EIM Investigator UI Guide is available for L2 Senior Investigator
    When I log into NetReveal as "l2_senior_investigator"
    And I am on Main Menu
    And I open menu item: "Help->EIM Investigator UI Guide"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out

  Scenario: Check if EIM Investigator UI Guide is available for L3 Investigator
    When I log into NetReveal as "l3_investigator"
    And I am on Main Menu
    And I open menu item: "Help->EIM Investigator UI Guide"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out

  Scenario: Check if EIM Investigator UI Guide is available for L3 Investigator
    When I log into NetReveal as "l3_investigator"
    And I am on Main Menu
    And I open menu item: "Help->EIM Investigator UI Guide"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out



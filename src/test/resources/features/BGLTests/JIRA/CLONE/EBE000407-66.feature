#mvn clean verify -Dtags="@EBE000407-66" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-66
@BGL
@FORTIS_CLONE
@todo
  #todo: wkow - prawdopodobnie do wywalenia - duplikat z S1

Feature: EBE000407-66
  Buttons Link To Minor Group  and Add To Minor Group are not visible on My Case Page for L2.investigator

  Background:
    Given I open NetReveal Environment

  Scenario: Check if  buttons Link To Minor Group  and Add To Minor Group are not visible on My Case Page
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And I log into NetReveal as "L2_Investigator"
    And At Home Page I switch to "My Active Cases" tab
    Then I assert that "Link to Minor Group" button is not displayed on My Active Cases section on homepage
    And I assert that "Add to Minor Group" button is not displayed on My Active Cases section on homepage
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    Then I assert that "Link to Minor Group" button is not displayed on My Cases page
    And I assert that "Add to Minor Group" button is not displayed on My Cases page
    And I am on Main Menu
    And I am logging out


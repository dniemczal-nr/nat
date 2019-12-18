#mvn clean verify -Dtags="@EBE000407-163" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-163
@BGL
@SCREENS
@todo
  #todo: wkow - prawdopodobnie jest to napisane w innym dużym teście S1 Homepage Features - pradopobnie do wywalenia?

Feature: EBE000407-163 on My Active Cases
  Check if changes on My Active Cases section are correctly displayed

  Background:
    Given I open NetReveal Environment

  Scenario: Check if changes on My Active Cases section are correctly displayed
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    #After new BGL Build assertions need to be reversed
    Then I am on homepage on "My Active Cases" section and I assert that button:
      | Send Email          | is visible     |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  #TODO: complete after BGL Build
  #L2 Senior Investigator
  #L3 Investigator
  #L3 Senior Investigator

#mvn clean verify -Dtags="@EBE000407-160" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-160
@BGL
@SCREENS
@todo
  #todo: wkow - prawdopodobnie jest to napisane w innym dużym teście S1 Homepage Features - pradopobnie do wywalenia?

Feature: EBE000407-160
  Check if changes on New Escalated Alerts L2 section are correctly displayed

  Background:
    Given I open NetReveal Environment

  Scenario: Check if changes on New Escalated Alerts L2 section are correctly displayed
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    #After new BGL Build assertions need to be reversed
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that table field:
      | Branch | is not visible |
      | Market | is not visible |
    #After new BGL Build assertions need to be reversed
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  #TODO: complete after BGL Build
  #L3 Investigator
  #L3 Senior Investigator
  #L2 Support

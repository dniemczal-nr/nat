#mvn clean verify -Dtags="@EBE000407-153" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-153
@BGL
@SCREENS
@todo
  #todo: wkow - prawdopodobnie jest to napisane w innym dużym teście S1 Homepage Features - pradopobnie do wywalenia?

Feature: EBE000407-153
  Check if changes on Workload L1 section are correctly displayed

  Background:
    Given I open NetReveal Environment

  Scenario: Check if changes on Workload L1 section are correctly displayed
    When I log into NetReveal as "l1_supervisor_cb"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Workload L1" tab
    #After new BGL Build assertions need to be reversed
    Then I am on homepage on "Workload L1" section and I assert that table field:
      | Branch        | is not visible |
      | Market        | is not visible |
      | Business Line | is visible     |
    #After new BGL Build assertions need to be reversed
    Then I am on homepage on "Workload L1" section and I assert that button:
      | Send Email | is visible |
    And I am on Main Menu
    And I am logging out

    #TODO: complete after BGL Build
    # L1 Support

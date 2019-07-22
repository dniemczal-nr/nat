#mvn clean verify -Dtags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Test
@NetReveal
@NetRevealCai
@NetRevealSanity
@P1
@NoWLM

Feature: NetReveal sanity tests

  Background:
    Given I open NetReveal Environment

  #Scenario: A test for NetReveal Login and Logout
  #  When I log into NetReveal as "admin"
  #  And I am on Main Menu
  #  And I am logging out
  #  Then I am on the NetReveal LoginPage

  Scenario: Create Manual Alert (UAR External Trigger) B.1
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer
    And I select first customer from the list
    And I fill the step2 fields and click save


    #Then I am logging out
    #And I am on the NetReveal LoginPage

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

  Scenario: Create Manual Alert (UAR Spontaneous) A.1
    When I log into NetReveal as "FO_Analyst_RPB"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create FO Alert"
    And I search for a customer
    And I select a customer from the list
    And I fill description field


    #Then I am logging out
    #And I am on the NetReveal LoginPage

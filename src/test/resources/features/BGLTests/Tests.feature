#mvn clean verify -Dtags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Test
@NetReveal
@NetRevealCai
@NetRevealSanity
@P1
@NoWLM

Feature: BGL Tests

  Background:
    Given I open NetReveal Environment

  #Scenario: A test for NetReveal Login and Logout
  #  When I log into NetReveal as "admin"
  #  And I am on Main Menu
  #  And I am logging out
  #  Then I am on the NetReveal LoginPage

  #Scenario: Create Manual Alert (UAR External Trigger) B.1
  #  When I log into NetReveal as "L2_Investigator"
  #  And I am on Main Menu
  #  And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
  #  And I search for a customer using Customer ID: "%"
  #  And I select first customer from the list
  #  And I fill the step2 fields and click save
  #  Then The alert is created and I am on details page

  #Scenario: Create Manual Alert (UAR – Other Department) C.2
  #  When I log into NetReveal as "L2_Investigator"
  #  And I am on Main Menu
  #  And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
  #  And I search for a customer using Customer ID: "%"
  #  And I select first customer from the list
  #  And I fill the step2 fieldsC1

  Scenario: Create Manual Alert (CA Non Sensitive) D.1
    When I log into NetReveal as "l1_analyst_rpb"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 1 Alert"
    And I search for a customer using Customer ID: "REF-BNP-TEST1-CUST009"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest D.1       |
      | Score         | 8888               |
    And I click save button to create new alert

    #Then I am logging out
    #And I am on the NetReveal LoginPage

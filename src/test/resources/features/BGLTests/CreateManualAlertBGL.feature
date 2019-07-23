#mvn clean verify -Dtags="@BGL" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@lw0
@BGL
@NetReveal
@NetRevealCai
@NetRevealSanity
@P0
@NoWLM

Feature: BGL Create Manual Alert
  Description: Smoke Tests
  Create Manual Alert (UAR External Trigger)
  Create Manual Alert (UAR – Other Department)
  Create Manual Alert (CA Non Sensitive)

  Background:
    Given I open NetReveal Environment

  Scenario: Create Manual Alert (UAR External Trigger) B.1
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that there are 2 options on the Alert Catergory drop down list BGL Create Alert Page
    Then I assert that "Other" option is visible on the Alert Category drop down list BGL Create Alert Page
    Then I assert that "Questions CFI" option is visible on the Alert Category drop down list BGL Create Alert Page
    #Then I assert that folowwing options are visible on the Alert Category drop down list BGL Create Alert Page:
    #  | option        |
    #  | Questions CFI |
    #  | Other         |

    
  #Scenario: Create Manual Alert (UAR External Trigger) B.1
  #  When I log into NetReveal as "L2_Investigator"
  #  And I am on Main Menu
  #  And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
  #  And I search for a customer using Customer ID: "%"
  #  And I select first customer from the list
  #  And I fill the step2 fields with the following data:
  #    | field       | value        |
  #    | Description | AutoTest B.1 |
  #    | Score       | 8888         |
  #  And I click save button to create new alert
  #  Then The alert is created and I am on details page
  #  Then I am logging out
  #  And I am on the NetReveal LoginPage

  #Scenario: Create Manual Alert (UAR – Other Department) C.1
  #  When I log into NetReveal as "L2_Investigator"
  #  And I am on Main Menu
  #  And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
  #  And I search for a customer using Customer ID: "%"
  #  And I select first customer from the list
  #  And I fill the step2 fields with the following data:
  #    | field         | value                  |
  #    | Description   | AutoTest C.1           |
  #    | Type/Sub-Type | UAR - Other Department |
  #    | Score         | 8888                   |
  #  And I click save button to create new alert
  #  Then I am logging out
  #  And I am on the NetReveal LoginPage

  #Scenario: Create Manual Alert (CA Non Sensitive) D.1
  #  When I log into NetReveal as "l1_analyst_rpb"
  #  And I am on Main Menu
  #  And I open menu item: "My Work->My Alerts->Create Level 1 Alert"
  #  And I search for a customer using Customer ID: "%"
  #  And I select first customer from the list
  #  And I fill the step2 fields with the following data:
  #    | field       | value        |
  #    | Description | AutoTest D.1 |
  #    | Score       | 8888         |
  #  And I click save button to create new alert
  #  Then I am logging out
  #  And I am on the NetReveal LoginPage
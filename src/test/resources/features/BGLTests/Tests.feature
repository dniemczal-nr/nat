#mvn clean verify -Dtags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Test

Feature: BGL Tests
  Description: For test purpose only!

  Background:
    Given I open NetReveal Environment

  #Scenario: A test for NetReveal Login and Logout
  #  When I log into NetReveal as "admin"
  #  And I am on Main Menu
  #  And I am logging out
  #  Then I am on the NetReveal LoginPage
  #  Then I am logging out
  #  And I am on the NetReveal LoginPage

  #Scenario: Close automated alert linked to a case @ level 2 B.3
  #  When I log into NetReveal as "L1_Analyst_rpb"
  #  And I am on Home Page and I enter into the first alert from My Active Alerts tab
  #  And I am on Alert Details Page and I complete Analysis section

  Scenario: Create Manual Alert (UAR External Trigger) B.1
    When I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value                                                     |
      | Description | AutoTest - Create Manual Alert (UAR External Trigger) B.1 |
      | Score       | 8888                                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that new alert properties are correct:
      | status     | Escalated            |
      | assignedTo | Tech L2 Investigator |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert      |
      | PerformedBy | Demo L2 Investigator |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |
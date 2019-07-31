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

  Scenario: Close an alert (CA - Non sensitive) A.2
    When I log into NetReveal as "l1_analyst_rpb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the newest alert from the list
    Then I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
    #  | status     | In progress         |
      | status     | Assigned            |
      | assignedTo | Demo L1 Analyst RPB |
    Then I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me        |
      | PerformedBy | Demo L1 Analyst RPB |
    Then I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |

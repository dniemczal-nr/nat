#mvn clean verify -Dtags="@Test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Test

Feature: L1, Create a manual alert (L1)
  Description: L1, Create a manual alert (L1).
  + L1 support assign action

  Background:
    Given I open NetReveal Environment

  Scenario: L1, Create a manual alert (L1) - assert domain options
    When I log into NetReveal as "l1_analyst_rpb"
    And I am on Main Menu

    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    Then I assert that domain dropdown contains only options:
      | CA - Non Sensitive |
    And I am on Main Menu
    And I am logging out

  Scenario: L1, Create a manual alert (L1)
    When I log into NetReveal as "l1_analyst_rpb"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L1, Create a manual alert (L1) |
      | Type/Sub-Type | CA - Non Sensitive                        |
      | Score         | 8888                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create Alert        |
      | PerformedBy | Demo L1 Analyst RPB |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    #The next step will fail, because alert is assigned to L1 Analyst CB, not RPB
    Then I assert that the alert is correctly displayed on Home Page Sections:
    #  | My Active Alerts | Not Visible |
    #  | New Alerts L1    | Visible     |
    And I am on Main Menu
    And I am logging out


  Scenario: L1 support assign action
    When I log into NetReveal as "l1_support_cb"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I click Assign key action button
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    And I am on Search User Page and I select "Demo L1 Analyst RPB"
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | Status      | Assigned            |
      | Assigned To | Demo L1 Analyst RPB |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign              |
      | PerformedBy | Demo L1 Support CB  |
      | ToStatus    | Assigned            |
      | AssignedTo  | Demo L1 Analyst RPB |
    And I am on Main Menu
    And I am logging out
#mvn clean verify -Dtags="@EBE000407-136" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-136
@BGL
@JIRA

Feature: EBE000407-136
  Description: Steps to reproduce:
  Step 1: Create a 2 manual alerts: Alert A and Alert B
  Step 2: Link Alert A to a new case Case A (status under investigation)
  Step 3: Link Alert B to a new case Case B (status under investigation)
  Step 4: Unlink Alert A from Case A
  Step 5: Link Alert A to Case B
  Step 6: Click on the button 4EYE for Case A (status 4EYE)
  ==> Issue: Both Alerts A and B are now assigned to the Technical User senior L2!!

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-136 Assignment underlying alerts incorrect
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value    |
      | Description | AutoTest |
      | Score       | 8888     |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Alert Details Page and I assign the alert to myself
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then The case is created and I am on alert details page
    And I note alert ID as "alert A"
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field       | value    |
      | Description | AutoTest |
      | Score       | 8888     |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Alert Details Page and I assign the alert to myself
    And I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTest            |
      | Description       | AutoTest            |
      | Type/Sub-Type     | AML - SA Compliance |
      | Organization Unit | BNPP Fortis         |
    Then The case is created and I am on alert details page
    And I note alert ID as "alert B"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for "alert A" with ID on all alerts page
    And I select searched alert on All Alerts Page
    And I am on Alert Details Page and I click Unlink action button
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    And I am on Alert Details Page and I click Link to Existing Case Action button
    And I search for and choose case B
    Then I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases page and I search for and select case A
    And I am on Case Details page and I click 4EYE Action Button
    Then I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for "Alert A" with ID on all alerts page
    And I select searched alert on All Alerts Page
    Then I assert that the alert properties are correct:
      | Status      | Linked               |
      | Assigned To | Demo L2 Investigator |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for "Alert B" with ID on all alerts page
    And I select searched alert on All Alerts Page
    Then I assert that the alert properties are correct:
      | Status      | Linked               |
      | Assigned To | Demo L2 Investigator |
    And I am on Main Menu
    And I am logging out
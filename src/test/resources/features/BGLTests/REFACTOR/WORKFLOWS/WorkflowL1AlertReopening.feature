#mvn clean verify -Dtags="@EBE000407-77" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-77
@BGL
@FORTIS_CLONE
@WORKFLOWS

Feature: Workflow: L1 supervisor alert reopening  - last updated on timestamp check
  Description: Alert / Case aging not updated when performing the action "Reopen"

  Background:
    Given I open NetReveal Environment

  Scenario: EBE000407-77 Check if Last Updated On date is updated after Reopen action (alert)
    When I log into NetReveal as "Demo L1 Analyst Commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest           |
      | Type/Sub-Type | CA - Non Sensitive |
      | Score         | 8888               |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    Then I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    Then I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "Demo L1 Supervisor Commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    And I am on Alert Details Page and I check Last Updated On date
    And I am on Alert Details Page and I click Reopen Action Button
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    Then I assert that Last Updated On date is different
    And I am on Main Menu
    And I am logging out
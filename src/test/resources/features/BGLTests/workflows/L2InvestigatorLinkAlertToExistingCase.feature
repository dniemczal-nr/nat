#mvn clean verify -Dtags="@CloseAlertCaNonSensitive" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2LinkAlertToExistingCase
@BGL
@BGLN
@workflow
@EBE000407-178

Feature: L2 Investigator, Link Alert To Existing Case
  Description: Smoke Tests P0


  Background:
    Given I open NetReveal Environment

  Scenario: L2 Investigator - Create Manual Alert
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                            |
      | Description   | AutoTest - L2 Investigator - Create Manual Alert |
      | Type/Sub-Type | External Triggers                                |
      | Score         | 8888                                             |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I am on Alert Details Page and I click Link to Existing Case Action button
    And I search for and choose case B
    Then I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest
    And I am on Main Menu
    And I am logging out
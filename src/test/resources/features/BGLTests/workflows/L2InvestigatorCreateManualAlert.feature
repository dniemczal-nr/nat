#mvn clean verify -Dtags="@L2InvestigatorCreateManualAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCreateManualAlert
@BGL
@BGLN
@workflow
@EBE000407-173

Feature: L2 Investigator - Create Manual Alert
  Description: L2 Investigator Creates alert manually via My Work->My Alerts->Create Level 2 Alert

  Background:
    Given I open NetReveal Environment

  Scenario: L2 Investigator - Create Manual Alert - Assert domain options
    #todo: lw0: user correction
    When I log into NetReveal as "demo l2 investigator commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    #todo: lw0: domain list check and confirmation
    Then I assert that domain dropdown does not contain options:
      | CA - Non Sensitive |
      | CA - Sensitive     |
    Then I assert that domain dropdown contains only options:
      | UAR - External trigger |
      | UAR - Other Department |
      | UAR - Escalated BH     |
      | UAR - Spontaneous      |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Create Manual Alert
    When I log into NetReveal as "demo l2 investigator commercial"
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
    And I assert that new alert properties are correct:
      | status     | Escalated            |
      | assignedTo | Tech L2 Investigator |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                           |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out
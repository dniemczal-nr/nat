@UltilWorkflow

Feature: WLM SAN & PEP Alert Workflow Disprove Action from New
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @NewToDisprove
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=DISPROVE; TC-467162 from <INITIAL_STATUS>
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value                  |
      | Date From       | 01/10/2009             |
      | Type/Sub-Type   | Sanctions & PEP        |
      | Alert Source    | Batch                  |
      | Active/Inactive | Active                 |
      | Status          | <INITIAL_STATUS>       |
      | Subject         | Customer               |
    And I open first available alert with number of matches "1"
    And I select key action "<USER_ACTION>" on Alert Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Match Disproved and Excluded  |
    When I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    And I log out

    Examples:
      | USER     | INITIAL_STATUS        | USER_ACTION |
      | admin    | New                   | Disprove    |
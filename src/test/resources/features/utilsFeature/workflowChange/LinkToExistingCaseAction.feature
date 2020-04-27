@UltilWorkflow

Feature: WLM SAN & PEP Alert Workflow Link to Existing Case Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @SuspectedToLinked
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=LINK TO EXISTING CASE; TC-467180
    Given I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/10/2009       |
      | Type/Sub-Type   | Sanctions & PEP  |
      | Alert Source    | Batch            |
      | Active/Inactive | Active           |
      | Status          | <INITIAL_STATUS> |
      | Subject         | Customer         |
    And I open first available alert
    And I select key action "<USER_ACTION>" on Alert Details Page
    And I select the following Sanctions & PEP flags in the Action Comment Section:
      | On Sanctions List   |
      | On PEP List         |
      | On RCA List         |
      | On Other Watch List |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    And I provide and submit a search criteria on Search Case page:
      | field     | value |
      | Case Name | A%    |
    And I select first case link on All Alerts page
    And I log out

    Examples:
      | USER          | INITIAL_STATUS | USER_ACTION           |
      | wlmsupervisor | Suspected      | Link to Existing Case |
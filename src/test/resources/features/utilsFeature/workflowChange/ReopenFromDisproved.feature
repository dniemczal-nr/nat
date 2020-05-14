@UltilWorkflow

Feature: WLM SAN & PEP Alert Workflow Reopen Action from Disproved
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @DisproveToReopen
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=REOPEN; TC-467170 from Disproved
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | <SOURCE>   |
      | Active/Inactive | Inactive   |
      | Status          | Disproved  |
    And I open first available alert on All Alerts Page
    And I select key action "Reopen" on Alert Details Page
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    And I log out

    Examples:
      | USER                    | TYPE                               | SOURCE    |
      | eqh_nonmdm_abs_sup      | WLM ABS-Customers-Employees-NonMDM | Batch     |
      | eqh_nonmdm_onboard_sup  | WLM NonMDM-EQH-Network-Onboarding  | Batch     |
      | eqh_fincen_supervisor   | WLM - FinCEN                       | Batch     |
      | eqh_realtime_supervisor | WLM - Realtime                     | Real Time |
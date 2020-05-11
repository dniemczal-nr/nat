@UltilWorkflow

Feature: WLM SAN & PEP Alert Workflow Refer Action from New
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @NewToReferred
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=REFER; TC-467181 from New
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | <TYPE>     |
      | Alert Source    | Batch      |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I open first available alert
    And I select key action "Refer" on Alert Details Page
    And I search and select user "<USER_VALUE>" on Assign Alert workflow
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Investigation Needed |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    And I log out

    Examples:
      | USER                    | USER_VALUE                   | TYPE                               |
      | eqh_nonmdm_abs_sup      | NonMDM ABS Supervisor        | WLM ABS-Customers-Employees-NonMDM |
      | eqh_nonmdm_onboard_sup  | NonMDM Onboarding Supervisor | WLM NonMDM-EQH-Network-Onboarding  |
      | eqh_fincen_supervisor   | FinCEN Supervisor            | WLM - FinCEN                       |
#      | eqh_realtime_supervisor | RealTime Supervisor          | WLM - Realtime                     |
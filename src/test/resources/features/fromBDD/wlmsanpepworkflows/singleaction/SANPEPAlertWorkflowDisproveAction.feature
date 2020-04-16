@NetRevealAxaUs
@WLMSANPEPAlertWorkflowSingleAction
@WLMSANPEPAlertWorkflowDisprove
@NowTesting

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Alert Workflow Action=DISPROVE; TC-435520,438287,438290,438291,438292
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
    And The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    #todo: validate in app
    And I take note of the Reason of Match & Watchlist Entry ID in All Matches section for verification
    When I select key action "<USER_ACTION>" on Alert Details Page
    #todo: validate in app
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Match Disproved and Excluded  |
    And I take note of the Exclusion List for verification
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "<NEW_STATUS>" on WLM Alert Details page
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
      | Closed on             |
    #todo: validate in app
    And I verify in All Matches section that All Matches has Excluded value "Yes"
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field                | value           |
      | Action               | <USER_ACTION>   |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value                        |
      | Action        | <USER_ACTION>                |
      | Performed By  | <USER_VALUE>                 |
#      | From Status   | <INITIAL_STATUS>             |
      | To Status     | <NEW_STATUS>                 |
      | Reason        | Match Disproved and Excluded |
    #todo: validate in app
    And I am on Main Menu
    When I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I verify that the Excluded Match is added into List Data section of the Exclusion List



    And I log out

    Examples:
      | USER     | USER_VALUE       | INITIAL_STATUS | NEW_STATUS  | USER_ACTION | ENABLED_KEY_ACTIONS                                                                             |
      | admin    | System User      | New            | Disproved   | Disprove    | Assign,Disprove,Match,Refer                                                                     |
@NetRevealAxaUs
@WLMSANPEPAlertWorkflowSingleAction
@WLMSANPEPAlertWorkflowAssign

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467161
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=ASSIGN; TC-467161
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
#      | Subject         | Customer               |
    And I open first available alert
    And The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    When I select key action "<USER_ACTION>" on Alert Details Page
    And I search and select user "<USER_VALUE>" on Assign Alert workflow
    And I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Alert ready for treatment   |
      | Other                       |
      | Reassign in absence         |
    And I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "<INITIAL_STATUS>" on WLM Alert Details page
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | field                 | value                       |
      | Assigned To           | <USER_VALUE>                |
      | Assigned By           | <USER_VALUE>                |
      | Last Updated By       | <USER_VALUE>                |
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field                | value           |
      | Action               | <USER_ACTION>   |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value                     |
      | Action        | <USER_ACTION>             |
      | Performed By  | <USER_VALUE>              |
      | From Status   | <INITIAL_STATUS>          |
      | To Status     | <INITIAL_STATUS>          |
      | Reason        | Alert ready for treatment |
    And I assert that status did not changed on Audit Log Page
    And I log out


    Examples:
      | USER              | USER_VALUE           | INITIAL_STATUS         | ENABLED_KEY_ACTIONS             | USER_ACTION                                                               |
      | wlmsupervisor     | wlm supervisor       | New                    | Disprove,Assign,Match,Refer     | Assign                                                                  |
#      | wlminvestigator   | wlm investigator     | New                    | Disprove,Assign,Match,Refer     | Assign                                                                  |
#      | wlmservicecenter  | wlm service center   | New                    | Disprove,Assign,Match,Refer     | Assign                                                                  |
#      | wlmcaseqa         | wlm case qa          | New                    | Disprove,Assign,Match,Refer     | Assign                                                                  |
@NetRevealAxaUs
@WLMSANPEPAlertWorkflowMassAction
@WLMSANPEPAlertWorkflowAssign

Feature: WLM SAN & PEP Alert Workflow Assign Mass Action
  As a WLM User
  I want to be able to perform the Mass workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM SAN & PEP Alert Workflow Mass Action=ASSIGN; TC-441182
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field           | value                  |
      | Date From       | 01/10/2009             |
      | Type/Sub-Type   | Sanctions & PEP        |
      | Data Source     | Subject                |
      | Alert Source    | Batch                  |
      | Active/Inactive | Active                 |
      | Status          | <INITIAL_STATUS>       |
    And I open Watch list Manager View on all Alerts Page
    And I checked "2" checkbox of the first record listed in Search results on All Alerts Page
    Then I open "Sanctions & PEP" Mass Action window on All Alert Page
    And I verify that Action dropdown in has mass actions: "<MASS_ACTIONS>" on All Alert Page
    And I provide all fields for Mass Action on All Alerts page:
      | field         | value                              |
      | Action        | <USER_ACTION>                      |
      | Reason        | Other                              |
      | Comment       | Custom comment for automated tests |
    And I assert that Reason dropdown has at least following options on Select Reason and Comment page:
      | Alert ready for treatment   |
      | Other                       |
      | Reassign in absence         |
    And I click button with role button and title "Save"
    When I search and select user "<USER_VALUE>" on Assign Alert workflow
    And I click button with role button and title "Save"
    Then Success prompt is visible on Any Page
    #first alert verification
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container
    Then I open first available alert
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | field                 | value                       |
      | Assigned To           | <USER_VALUE>                |
      | Assigned By           | <USER_VALUE>                |
      | Last Updated By       | <USER_VALUE>                |
    And I assert that status of the alert is "<INITIAL_STATUS>" on WLM Alert Details page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field                | value           |
      | Action               | <USER_ACTION>   |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value             |
      | Action        | <USER_ACTION>     |
      | Performed By  | <USER_VALUE>      |
      | From Status   | <INITIAL_STATUS>  |
      | To Status     | <INITIAL_STATUS>  |
      | Reason        | Other             |
    And I assert that status did not changed on Audit Log Page
    And I am logging out
    #second alert verification
    Given I open NetReveal Environment
    And I log into NetReveal as "<USER>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for alert ID saved in container
    Then I open first available alert
    And I open Alert Management tab on the Alert details screen
    And I verify the following fields in Sanctions & PEP Alert Management Tab:
      | field                 | value                       |
      | Assigned To           | <USER_VALUE>                |
      | Assigned By           | <USER_VALUE>                |
      | Last Updated By       | <USER_VALUE>                |
    And I assert that status of the alert is "<INITIAL_STATUS>" on WLM Alert Details page
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field                | value           |
      | Action               | <USER_ACTION>   |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value             |
      | Action        | <USER_ACTION>     |
      | Performed By  | <USER_VALUE>      |
      | From Status   | <INITIAL_STATUS>  |
      | To Status     | <INITIAL_STATUS>  |
      | Reason        | Other             |
    And I assert that status did not changed on Audit Log Page
    And I am logging out

    Examples:
      | USER           | USER_VALUE     | INITIAL_STATUS | USER_ACTION | MASS_ACTIONS                                                                                    |
      | wlmsupervisor  | wlm supervisor | New            | Assign      | Assign,Disprove,Link to Current Case,Link to Existing Case,Link to New Case,Match,Refer         |

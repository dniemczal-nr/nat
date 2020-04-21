@NetRevealAxaUs
@WLMSANPEPAlertWorkflowSingleAction
@WLMSANPEPAlertWorkflowDisprove

Feature: WLM SAN & PEP Alert Workflow Single Action
  As a WLM User
  I want to be able to perform the Single workflow action on Sanctions & PEP Alerts
  So that this will allows me to move the alert to the expected status

  Background:
    Given I open NetReveal Environment

  @TC467162
  @TC467165
  @TC467166
  @TC467183
  @TC467184
  Scenario Outline: WLM SAN & PEP Alert Workflow Action=DISPROVE; TC-467162,467165,467166,467183,467184 from <INITIAL_STATUS>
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
    Then The only Key Action Buttons present and enabled on the Alert Details page are: "<ENABLED_KEY_ACTIONS>"
    And I take note of the Reason of Match & Watchlist Entry ID in All Matches section for verification
    When I select key action "<USER_ACTION>" on Alert Details Page
    Then I assert that Reason dropdown contains only following options on Select Reason and Comment page:
      | Match Disproved and Excluded  |
    And I take note of the Exclusion List for verification
    When I enter a comment "Custom comment for automated tests" and submit on Action Comment section
    Then Success prompt is visible on Any Page
    And I assert that status of the alert is "<NEW_STATUS>" on WLM Alert Details page
    When I open Alert Management tab on the Alert details screen
    Then I verify the following fields are visible in Sanctions & PEP Alert Management Tab:
      | Assigned To           |
      | Assigned By           |
      | Last Updated By       |
      | Closed on             |
    And I verify in All Matches section that All Matches has Excluded value "Yes"
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field                | value           |
      | Action               | <USER_ACTION>   |
    Then Subject Alert Audit Log Table shows values as follows in Audit Log:
      | field         | value                        |
      | Action        | <USER_ACTION>                |
      | Performed By  | <USER_VALUE>                 |
      | To Status     | <NEW_STATUS>                 |
      | Reason        | Match Disproved and Excluded |
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I verify that the Excluded Match is added into List Data section of the Exclusion List
    And I log out

    Examples:
      | USER     | USER_VALUE       | INITIAL_STATUS        | NEW_STATUS  | USER_ACTION | ENABLED_KEY_ACTIONS                                                                             |
      | admin    | System User      | New                   | Disproved   | Disprove    | Assign,Disprove,Match,Refer                                                                     |
#      | admin    | System User      | Suspected             | Disproved   | Disprove    | Assign,Confirm,Disprove,Link to Existing Case,Link to New Case,Link to Current Case             |
#      | admin    | System User      | Awaiting Information  | Disproved   | Disprove    | Assign,Confirm,Disprove,Match,Info Received                                                     |
#      | admin    | System User      | Referred              | Disproved   | Disprove    | Assign,Confirm,Disprove,Match,Request Info                                                      |
#      | admin    | System User      | Reopened              | Disproved   | Disprove    | Assign,Confirm,Disprove,Match,Refer,Link to Existing Case,Link to New Case,Link to Current Case |
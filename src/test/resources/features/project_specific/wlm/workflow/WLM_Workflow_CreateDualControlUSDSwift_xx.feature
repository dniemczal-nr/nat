@all
@common
@wlm
@P2
@WLM_CreateDualControlUSDSwift_xx
Feature: [WLM][P2][DNBPLATMIG-4549] Workflow - Create dual control for usd payments mt103 within swift_xx (workflow changes)

  Background:
    Given I open environment

  @DNBPLATMIG-4549
  Scenario Outline: [AC S12] Create dual control for usd payments mt103 within swift_xx (workflow changes)
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Alert with id: "<alertID>" with view: "Watch List Manager"
    Then I see page with title: "EIM: Alert: <alertID>"
    And I see value: "USD" in field: "Currency"
    When I click on tab with label: "Alert Details"
    Then I see value: "<datasource>" in field: "pairRight fieldspan_WLM_AlertDetails_DataSource"
    When I select value: "Release" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    Then I see warning containing message: "DNBWRN0001 - Dual Control is required. Reassign the alert for Dual Control."
    When I select value: "Reassign for Dual Control" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    Then I see page with title: "Search Approvers for Dual Control"
    When I click on link with text: "<assignedToName>"
    When I go to Alert with id: "<alertID>"
    When I click on tab with label: "Alert Details"
    Then I see following values in field
      | VALUE                       | FIELD NAME                                      |
      | Reassigned for Dual Control | pairRight fieldspan_WLM_AlertDetails_Status     |
      | <assignedToName>            | pairRight fieldspan_WLM_AlertDetails_AssignedTo |
    And I logout from application
    When I log into application by login: "<assignedToUser>" and password: "<assignedToPassword>"
    And I go to Alert with id: "<alertID>"
    Then I see page with title: "EIM: Alert: <alertID>"
    When I select value: "Release" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I go to Alert with id: "<alertID>"
    Then I see page with title: "EIM: Alert: <alertID>"
    When I click on tab with label: "Alert Details"
    Then I see value: "Released" in field: "pairRight fieldspan_WLM_AlertDetails_Status"
    And I logout from application

    Examples:
      | user                 | password  | alertID               | datasource | assignedToUser | assignedToPassword | assignedToName |
      | dnb_wlm_investigator | Password1 | WSR230131000000003052 | SWIFT_NO   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | WSR230131000000003048 | SWIFT_GB   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | WSR230131000000003051 | SWIFT_SE   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | WSR230201000000003129 | SWIFT_DE   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | WSR230131000000003049 | SWIFT_DK   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | WSR230131000000003046 | SWIFT_FI   | dnb_wlm_rt     | Password1          | WLM RealTime   |
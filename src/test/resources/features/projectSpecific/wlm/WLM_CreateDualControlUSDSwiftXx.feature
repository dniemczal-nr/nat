@all
@wlm
@P2
@WLM_CreateDualControlUSDSwift_xx
Feature: [WLM][P2][DNBPLATMIG-4549] WLM - Create dual control for usd payments mt103 within swift_xx (workflow changes)

  Background:
    Given I open environment

  @DNBPLATMIG-4549_Prerequirements
  Scenario Outline: [AC S12] Sending message with SWIFT_DE
    When I log into application by login: "<user>" and password: "<password>"
    And I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | user  | password | fileName                     |
      | admin | password | DNBPLATMIG-4549_SWIFT_DE.xml |

  @DNBPLATMIG-4549
    @alamakota1
  Scenario Outline: [AC S12] Create dual control for usd payments mt103 within swift_xx (workflow changes)
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<datasource>" from dropdown list with name: "AT_DATASOURCE_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    Then I see page with title: "EIM: Alert: "
    And I see value: "USD" in field: "cell_WLM_MessageDetailsCurrency" in the table
    When I click on tab with label: "Alert Details"
    And I store value in field: "ALERT_IDENTIFIER"
    When I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I enter value: "DNBPLATMIG-4549 <datasource>" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0001 - Dual Control is required. Reassign the alert for Dual Control."
    When I select value: "Reassign for Dual Control" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see page with title: "Search Approvers for Dual Control"
    When I enter value: "<assignedToName>" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_DNB_WLM_AlertDCApproverNameResults" in section name: "Matching Users"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I click on tab with label: "Alert Details"
    Then I see following values in field
      | VALUE                       | FIELD NAME                                      |
      | Reassigned for Dual Control | pairRight fieldspan_WLM_AlertDetails_Status     |
      | <assignedToName>            | pairRight fieldspan_WLM_AlertDetails_AssignedTo |
    And I logout from application
    When I log into application by login: "<assignedToUser>" and password: "<assignedToPassword>"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    Then I see page with title: "EIM: Alert:"
    When I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I enter value: "DNBPLATMIG-4549 <datasource> Release" to text field: "COMMENT"
    And I click button with label: "Save"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    Then I see page with title: "EIM: Alert:"
    When I click on tab with label: "Alert Details"
    Then I see value: "Released" in field: "pairRight fieldspan_WLM_AlertDetails_Status"
    And I logout from application

    Examples:
      | user                 | password  | datasource | assignedToUser | assignedToPassword | assignedToName |
      | dnb_wlm_investigator | Password1 | SWIFT_NO   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | SWIFT_GB   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | SWIFT_SE   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | SWIFT_DK   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | SWIFT_FI   | dnb_wlm_rt     | Password1          | WLM RealTime   |
      | dnb_wlm_investigator | Password1 | SWIFT_DE   | dnb_wlm_rt     | Password1          | WLM RealTime   |
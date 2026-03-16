#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1273
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1273] - When WLM Alert status changes from Reopened to Disproved then the reason on Audit log is coming as 'Other'.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Inactive   |
      | Status               | Closed     |
    And I wait for end of the processing
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I select key action type: "Reopen"
    And I enter value: "BEAST test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Reopened   |
    Then I see at least: "1" rows in All Alerts section
    When I select the first not locked Wlm Alert on the All Alerts Page
    And I click on checkbox with id: "allboxId_WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47"
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "False Match" as Outcome in Outcome Window on Alert Details Page
    And I enter value: "BEAST MK test" to text field with Id: "VMWLM_OutcomeActionFromAllMatches__WLM_Outcome_CommentMass"
    And I click save in Outcome Window on Alert Details Page
    And I click element with label: "Audit"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value       |
      | From Status | Reopened    |
      | To Status   | Disproved   |
      | Reason      | False Match |
    When I select key action type: "Reopen"
    And I select a random value from the dropdown with id "WLM__ReasonAndComment_for_ReOpen__REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndComment_for_ReOpen__WLM_Comment"
    And I click button with label: "Save"
    When I select key action type: "Close"
    And I select a random value from the dropdown with id "WLM__ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
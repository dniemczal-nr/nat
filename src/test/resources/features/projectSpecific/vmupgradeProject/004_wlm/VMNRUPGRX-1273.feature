#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1273
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1273] - When WLM Alert status changes from Reopened to Disproved then the reason on Audit log is coming as 'Other'.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
    | field                | value      |
    | Created Between/From | 01/01/2015 |
    | Active/Inactive      | Inactive   |
    | Status               | Closed     |
    Then I enter value: "100" to text field with Id: "WLM_AlertsSearchResults_interactiveListTable_EIM_InvestigatAlertsMyAlerts_AgeInDays_filterCell_1"
    And I wait for end of the processing
    When I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I select key action type: "Reopen"
    And I enter value: "BEAST test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
      | Status               | Reopened   |
    Then I see at least: "1" rows in All Alerts section
    Then I select the first not locked Wlm Alert on the All Alerts Page
    Then I select "1" checkbox in All Matches tab on Alert Details Page
    Then I perform an Outcome action in All Matches tab on Alert Details Page
    Then I select "False Match" as Outcome in Outcome Window on Alert Details Page
    Then I enter value: "BEAST MK test" to text field with Id: "VMWLM_OutcomeActionFromAllMatches__WLM_Outcome_CommentMass"
    Then I click save in Outcome Window on Alert Details Page
    Then I click element with label: "Audit"
    Then I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field                | value         |
      | From Status          | Reopened      |
      | To Status            | Disproved     |
      | Reason               | False Match   |

    Examples:
      | user  |
      |test_lpe_inv         |
      |test_lpe_mgr         |
      |test_lpe_risksysmgr   |
      |test_lpe_fraudtech   |
      |test_lpe_supr        |
      |test_lpe_snrinv      |
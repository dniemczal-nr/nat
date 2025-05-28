#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1273
@wlm_regression
@full_regression

@mk_testing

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
    Then I click element by id: "VMWLM_AlertsSearch__ACTIVE_FLAG"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    Then I select value: "Reopened" from dropdown list with name: "STATUS_ID"
    Then I click button with label: "Search"
    Then I select the first available alert on All Alerts Page

    Then I select "1" checkbox in All Matches tab on Alert Details Page
    Then I perform an Outcome action in All Matches tab on Alert Details Page
    Then I select "Undetermined" as Outcome in Outcome Window on Alert Details Page
    Then I enter value: "BEAST MK test" to text field with Id: "VMWLM_OutcomeActionFromAllMatches__WLM_Outcome_CommentMass"
    Then I click save in Outcome Window on Alert Details Page

    Then I click element with label: "Audit"
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field                | value         |
      | From Status          | Reopened      |
      | To Status            | Disproved     |
      | Reason               | Undetermined  |


    Examples:
      | user  |
      |test_lpe_inv         |
#      |test_lpe_mgr         |
#      |test_lpe_risksymgr   |
#      |test_lpe_fraudtech   |
#      |test_lpe_supr        |
#      |test_lpe_snrinv      |
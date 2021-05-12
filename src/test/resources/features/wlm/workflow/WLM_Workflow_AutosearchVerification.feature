@ignore
@REVIEW_ME
@wlm
@P3
@Autosearch
Feature: [WLM][P3] User autosearch after run of particular actions

  Background:
    Given I open environment

  @DNBPLATMIG-290
  Scenario: Test for autosearch on Home Page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Create User" to call screen
    And I enter value: "dualcontrol_autosearch" to text field: "LOGIN"
    And I enter value: "Password1" to text field: "PASSWORD"
    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
    And I enter value: "Dual" to text field: "FIRST_NAME"
    And I enter value: "Autosearch" to text field: "LAST_NAME"
    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I click on tab with label: "Groups"
    And I select values: "Prg-NR_Norway_Approver_Payment-DNB" from multi-choice list with name: "LIST_FROM"
    And I click button to move from left to right
    And I select values: "Prg-NR_Norway_Payment-DNB" from multi-choice list with name: "LIST_FROM"
    And I click button to move from left to right
    And I click button with label: "Save"
    And I select menu option: "Logout" to call screen
    Then I log into application by login: "dualcontrol_autosearch" and password: "Password1"
    And I wait here for: "5" seconds
#    And I see at least: "1" rows in section name: "WLM Payments"
    And I select menu option: "Logout" to call screen

#  @DNBPLATMIG-290
#  Scenario: Test for autosearch after Reassign for Investigation and Dual Control
#    When I log into application by login: "admin" and password: "password"
#    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_AUTOSEARCH_01" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Reassign for Investigation"
#    And I see at least: "1" rows in section name: "Matching Users"
#    And I click button with label: "Cancel"
#    And I run action: "Reassign for Dual Control"
#    And I see at least: "1" rows in section name: "Matching Users"
#    And I click button with label: "Cancel"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
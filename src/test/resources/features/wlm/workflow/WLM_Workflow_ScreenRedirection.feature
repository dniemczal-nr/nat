#@all
#@wlm
#@P3
#@WLM_AlertWorkflowRedirection
#Feature: [WLM][P3] Screen redirection after particular actions
#
#  Background:
#    Given I open environment
#
#  @DNBPLATMIG-34
#  Scenario:  Screen redirection after particular actions
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Administration->Authentication->Create User" to call screen
#    And I enter value: "dualcontrol_red_at_1" to text field: "LOGIN"
#    And I enter value: "Password1" to text field: "PASSWORD"
#    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
#    And I enter value: "Dual" to text field: "FIRST_NAME"
#    And I enter value: "Redirection" to text field: "LAST_NAME"
#    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
#    And I click button with label: "Save"
#    And I click element with label: "Groups"
#    And I select values: "Prg-NR_Norway_Approver_Payment-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Payment-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I click button with label: "Save"
#    And I go to alert details related to message "AT#T#2019#REDIRECTION_01" and store alert ID in ALERT_IDENTIFIER
#    And I run Reassign for Investigation action and assign alert to: "admin lastname" with comment: ""
#    And I see page with title: "Payments Home Page"
#    And I click on link with text: "[ALERT_IDENTIFIER]"
#    And I run Request Block action
#    And I see page with title: "EIM: Alert:"
#    And I run Block action with reason ""
#    And I see page with title: "Home Page"
##    And I click on link with text: "[ALERT_IDENTIFIER]"
##    And I run Release action with reason ""
##    And I see page with title: "Home page"
#    And I logout from application
#    Then I am on login page
#
##  @DNBPLATMIG-34
##  Scenario:  Screen redirection after Release action
##    When I log into application by login: "admin" and password: "password"
##    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_REDIRECTION_02" and store alert ID in ALERT_IDENTIFIER
##    And I run Reassign for Dual Control action, assign to: "Dual Redirection"
##    And I see page with title: "Payments Home Page"
##    Then I logout from application
##    And I log into application by login: "dualcontrol_red" and password: "Password1"
##    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_REDIRECTION_02" and store alert ID in ALERT_IDENTIFIER
##    And I run action: "Release"
##    And I see page with title: "Home Page"
##    And I logout from application
##    Then I am on login page

#@all
#@wlm
#@P2
#@WLM_AlertMassWorkflow
#Feature: [WLM][P2] Final workflow verification for mass actions
#
#  Background:
#    Given I open environment
#
#  @DNBPLATMIG-34
#  Scenario:  Test for workflow configuration
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Administration->Authentication->Create User" to call screen
#    And I enter value: "dualcontrol_massaction_1" to text field: "LOGIN"
#    And I enter value: "Password1" to text field: "PASSWORD"
#    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
#    And I enter value: "dualcontrol_massaction" to text field: "FIRST_NAME"
#    And I enter value: "Action" to text field: "LAST_NAME"
#    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
#    And I click button with label: "Save"
#    And I click element with label: "Groups"
#    And I select values: "Prg-NR_Norway_Approver_Payment-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Payment-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I click button with label: "Save"
#    ## User without permissions
#    And I select menu option: "Administration->Authentication->Create User" to call screen
#    And I enter value: "dualcontrol_foureyes_sec_1" to text field: "LOGIN"
#    And I enter value: "Password1" to text field: "PASSWORD"
#    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
#    And I enter value: "Mass Four" to text field: "FIRST_NAME"
#    And I enter value: "Eyes Action" to text field: "LAST_NAME"
#    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
#    And I click button with label: "Save"
#     And I click element with label: "Groups"
#    And I select values: "Prg-NR_Norway_Approver_Payment-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Payment-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I click button with label: "Save"
#    And I logout from application
#
##  @DNBPLATMIG-34
##  Scenario Outline:  Reassign for Investigation Mass actions with reassignment
##    When I log into application by login: "dualcontrol_massaction" and password: "Password1"
##    And I search for alert on home page related message: "<MESSAGE_ID>"
##    And I click on select check box in row: "1" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I click on select check box in row: "2" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I hove over Key Actions button
##    And I click element with label: "WLM - Real Time"
##    And I select value: "<ACTION_NAME>" from dropdown list with name: "ACTION_CODE"
##    And I wait here for: "1" seconds
##    And I select value: "<REASON>" from dropdown list with name: "REASON_CODE"
##    And I wait here for: "2" seconds
##    And I click element by id: "WLM_MassActionWorkflowRT_PopupWLM_SaveMassAction10"
##    And I enter value: "Mass Four Eyes Action" to text field: "USER_NAME"
##    And I click button with label: "Search"
##    And I click on link in row: "1" in field "<FIELD>" in section name: "<SECTION_NAME>"
##    And I logout from application
##    And I log into application by login: "dualcontrol_foureyes_sec" and password: "Password1"
##    And I search for alert on home page related message: "<MESSAGE_ID>"
##    And I see value: "<STATUS>" in field: "STATUS_NAME" in row: "1" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I wait here for: "5" seconds
##    And I see value: "<STATUS>" in field: "STATUS_NAME" in row: "2" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I logout from application
##    Then I am on login page
##    Examples:
##      | MESSAGE_ID                        | ACTION_NAME                | REASON                     | FIELD                        | SECTION_NAME   | STATUS |
##      | AT#T#2019#MASS#FOT_DS_USD_INV_WF% | Reassign for Investigation | Reassign for investigation | DNB_WLM_AlertUserNameResults | Matching Users | New    |
##
##  @DNBPLATMIG-34
##  Scenario Outline:  Reassign for Dual Control actions with reassignment
##    When I log into application by login: "dualcontrol_massaction" and password: "Password1"
##    And I search for alert on home page related message: "<MESSAGE_ID>"
##    And I click on select check box in row: "1" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I click on select check box in row: "2" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I hove over Key Actions button
##    And I click element with label: "WLM - Real Time"
##    And I select value: "<ACTION_NAME>" from dropdown list with name: "ACTION_CODE"
##    And I wait here for: "1" seconds
##    And I select value: "<REASON>" from dropdown list with name: "REASON_CODE"
##    And I wait here for: "2" seconds
##    And I click element by id: "WLM_MassActionWorkflowRT_PopupWLM_SaveMassAction10"
##    And I enter value: "Mass Four Eyes Action" to text field: "USER_NAME"
##    And I click button with label: "Search"
##    And I click on link in row: "1" in field "<FIELD>" in section name: "<SECTION_NAME>"
##    And I logout from application
##    And I log into application by login: "dualcontrol_foureyes_sec" and password: "Password1"
##    And I search for alert on home page related message: "<MESSAGE_ID>"
##    And I see value: "<STATUS>" in field: "STATUS_NAME" in row: "1" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I wait here for: "5" seconds
##    And I see value: "<STATUS>" in field: "STATUS_NAME" in row: "2" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I logout from application
##    Then I am on login page
##    Examples:
##      | MESSAGE_ID                       | ACTION_NAME               | REASON                | FIELD                              | SECTION_NAME   | STATUS                      |
##      | AT#T#2019#MASS#FOT_DS_USD_DC_WF% | Reassign for Dual Control | Dual Control Demanded | DNB_WLM_AlertDCApproverNameResults | Matching Users | Reassigned for Dual Control |
#
##  @DNBPLATMIG-34
##  Scenario Outline:  Mass actions - Request Block
##    When I log into application by login: "dualcontrol_massaction" and password: "Password1"
##    And I go to Home Page
##    And I maximise section: "Search for Alerts"
##    And I wait here for: "2" seconds
##    And I click section with label: "Linked To"
##    And I enter value: "AT#T#2019#MASS#WF_USD02%" to text field: "AT_MESSAGE_IDENTIFIER"
##    And I click button with label: "Search"
##    And I click on select check box in row: "1" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I click on select check box in row: "2" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I hove over Key Actions button
##    And I click element with label: "WLM - Real Time"
##    And I select value: "<ACTION_NAME>" from dropdown list with name: "ACTION_CODE"
##    And I wait here for: "1" seconds
##    And I select value: "<REASON>" from dropdown list with name: "REASON_CODE"
##    And I wait here for: "2" seconds
##    And I click element by id: "WLM_MassActionWorkflowRT_PopupWLM_SaveMassAction10"
##    And I wait for end of the processing
##    And I see value: "<STATUS>" in field: "STATUS_NAME" in row: "1" in section name: "Matching Alerts"
##    And I wait here for: "5" seconds
##    And I see value: "<STATUS>" in field: "STATUS_NAME" in row: "2" in section name: "Matching Alerts"
##    And I logout from application
##    Then I am on login page
##    Examples:
##      | ACTION_NAME   | REASON        | STATUS          |
##      | Request Block | Not mentioned | Block Requested |
##
##  @DNBPLATMIG-34
##  Scenario Outline:  Mass actions - Release with sufficient permissions
##    When I log into application by login: "dualcontrol_foureyes_sec" and password: "Password1"
##    And I search for alert on home page related message: "<MESSAGE_ID>"
##    And I click on select check box in row: "1" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I click on select check box in row: "2" in section id: "DNB_WLM_HomeAlertsSearchResults"
##    And I hove over Key Actions button
##    And I click element with label: "WLM - Real Time"
##    And I select value: "<ACTION_NAME>" from dropdown list with name: "ACTION_CODE"
##    And I wait here for: "1" seconds
##    And I select value: "<REASON>" from dropdown list with name: "REASON_CODE"
##    And I wait here for: "2" seconds
##    And I click element by id: "WLM_MassActionWorkflowRT_PopupWLM_SaveMassAction10"
##    # Moving to All Alerts - Released alerts are not displayed on home page
##    And I select menu option: "Group Work->All Alerts" to call screen
##    And I see page with title: "EIM: Search Alerts"
##    And I click button with label: "Clear"
##    And I select View with name: "Watch List Manager"
##    And I click section with label: "Assignment Attributes"
##    And I click section with label: "Linked To"
##    And I click section with label: "Supplementary Attributes"
##    And I click radio button with label: "All"
##    And I enter value: "<MESSAGE_ID>" to text field: "AT_MESSAGE_IDENTIFIER"
##    And I click button with label: "Search"
##    And I see value: "<STATUS>" in field: "STATUS_NAME" in row: "1" in section name: "Matching Alerts"
##    And I wait here for: "5" seconds
##    And I see value: "<STATUS>" in field: "STATUS_NAME" in row: "2" in section name: "Matching Alerts"
##    And I logout from application
##    Then I am on login page
##    Examples:
##      | MESSAGE_ID                       | ACTION_NAME | REASON                    | STATUS   |
##      | AT#T#2019#MASS#FOT_DS_USD_DC_WF% | Release     | Irrelevant alert, bad hit | Released |

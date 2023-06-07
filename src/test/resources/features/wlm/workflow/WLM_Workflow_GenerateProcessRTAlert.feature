@ignore
@REVIEW_ME
#@wlm
@P2
@GenerateWLMAlerts
Feature: [WLM][P2][DNBPLATMIG-34] Workflow - Generate and process single WLM RT alerts

  Background:
    Given I open environment

#  @DNBPLATMIG-34
#  Scenario:  Load RT transactions from file and screen them
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Services Manager->Send Test Message" to call screen
#    And I see page with title: "Send Real-Time Message"
#    And I set variable: "MESSAGE_ID" with value: "IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#0"
#    And I read message with Id: "[MESSAGE_ID]" from file: "SWIFT_msg_20181228.txt"
#    And I enter value: "[MESSAGE_CONTENT]" to text field: "MESSAGE_TEXT"
#    And I click button with label: "Send"
#    And I wait here for: "15" seconds
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I see page with title: "EIM: Search Alerts"
#    #select view
#    And I select View with name: "Watch List Manager"
#    # open section divider
#    And I click section with label: "Linked To"
#    And I click section with label: "Assignment Attributes"
#    And I click radio button with label: "Unassigned"
#    And I enter value: "[MESSAGE_ID]" to text field: "AT_MESSAGE_IDENTIFIER"
#    And I click button with label: "Search"
#    # check if the search return any row in the list
#    And I see at least: "1" rows in section name: "Matching Alerts"
#    # assign alert to me
#    And I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching Alerts"
#    And I see page with title: "EIM: Alert"
#    And I run Request Block action
#    And I see value: "Block Requested" in field: "cell_EIM_AuditToStatus" in row: "1" in section id: "WLM_AlertAuditLog_EimInt_v46"
#    And I run Block action with reason "" and back to alert details
#    And I see value: "Blocked" in field: "cell_EIM_AuditToStatus" in row: "1" in section id: "WLM_AlertAuditLog_EimInt_v46_listTable"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-34
  Scenario:  Load RT transactions from file, screen and process them
    When I clear all msgs from queue: "DNB_QA_UI.MSGHUBRESPONSEQUEUE"
    And I log into application by login: "admin" and password: "password"
    And I read message with number: "3" from file: "SWIFT_msg_20181228.txt" and send it to queue: "DNB_QA_UI.REALTIMEQUEUE"
    And I wait here for: "5" seconds
    And I read msg from queue: "DNB_QA_UI.MSGHUBRESPONSEQUEUE" with Id: "[MESSAGE_ID]" containing text: "HIT|HOLDING"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I see page with title: "EIM: Search Alerts"
    #select view
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    # open section divider
    And I click section with label: "Linked To"
    And I click section with label: "Assignment Attributes"
    And I click radio button with label: "Unassigned"
    And I enter value: "[MESSAGE_ID]" to text field: "AT_MESSAGE_IDENTIFIER"
    And I wait here for: "30" seconds
    And I click button with label: "Search"
    # check if the search return any row in the list
    And I see at least: "1" rows in section name: "Matching WLM Alerts"
    # assign alert to me
    And I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching WLM Alerts"
    And I see page with title: "EIM: Alert"
    And I run Request Block action
    And I see value: "Block Requested" in field: "cell_EIM_AuditToStatus" in row: "1" in section id: "WLM_AlertAuditLog_EimInt_v46"
    # start second workflow
    And I run Block action with reason "" and back to alert details
    And I see value: "Blocked" in field: "cell_EIM_AuditToStatus" in row: "1" in section id: "WLM_AlertAuditLog_EimInt_v46_listTable"
    And I logout from application
    Then I am on login page

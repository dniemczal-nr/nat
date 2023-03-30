@all
@wlm
@P1
@WLM_AlertWorkflow123
Feature: [WLM][P1] Final workflow verification

  Background:
    Given I open environment

  @DNBPLATMIG-145
  @DNBPLATMIG-299
  Scenario:  Check actions Reassign for Investigation and Request Block on alert in status New
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I set variable: "MESSAGE_ID" with value: "%0%"
    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
    And I run action: "Reassign for Investigation", status in: "New", status out: "New", reason: "", assign to: "admin lastname"
    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
    And I run action: "Request Block", status in: "New", status out: "Block Requested", reason: "", assign to: ""
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-145
  @DNBPLATMIG-299
  Scenario:  Check actions Request Block, Reassign for Investigation and Request Transaction Information on alert in status New
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Payments"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Payments"
    And I click on tab with label: "Alert Details"
    And I store value in field: "ALERT_IDENTIFIER"
    And I see alert status: "New"
#    And I run action: "Request Block", status in: "New", status out: "Block Requested", reason: "", assign to: ""
    And I click WLM Payments Key Action button with label: "Request Block"
    And I see alert status: "Block Requested"
    And I click WLM Payments Key Action button with label: "Reassign for Investigation"
    And I enter value: "wlm investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_DNB_WLM_AlertUserNameResults" in section name: "Matching Users"
    And I see success containing message: "Workflow action completed."
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I click on tab with label: "Alert Details"
    And I see value: "wlm investigator" in field: "ASSIGNED_TO"
    And I click WLM Payments Key Action button with label: "Request Transaction Information"
    And I see success containing message: "Workflow action completed."
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I see alert status: "Pending"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario:  Check actions Request Block and Release on alert in status New
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#WF_EUR03"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Request Block", status in: "New", status out: "Block Requested", reason: "", assign to: ""
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Release", status in: "Block Requested", status out: "Released", reason: "", assign to: ""
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario:  Check actions Request Block and Block on alert in status New
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#WF_EUR04"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Request Block", status in: "New", status out: "Block Requested", reason: "", assign to: ""
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Block", status in: "Block Requested", status out: "Blocked", reason: "Real hit, transaction frozen", assign to: ""
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario:  Check actions Request Transaction Information and Reassign for Investigation on alert in status New
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#WF_EUR05"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Request Transaction Information", status in: "New", status out: "Pending", reason: "", assign to: ""
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Reassign for Investigation", status in: "Pending", status out: "Pending", reason: "", assign to: "admin lastname"
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario:  Check actions Request Transaction Information and Request Block on alert in status New
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#WF_EUR06"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Request Transaction Information", status in: "New", status out: "Pending", reason: "", assign to: ""
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Request Block", status in: "Pending", status out: "Block Requested", reason: "", assign to: ""
#    And I logout from application
#    Then I am on login page

#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario:  Check actions Request Transaction Information and Release actions on alert in status New
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#WF_EUR07"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Request Transaction Information", status in: "New", status out: "Pending", reason: "", assign to: ""
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Release", status in: "Pending", status out: "Released", reason: "False match, but potential hit", assign to: ""
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario:  Check action Release and Case actions on alert in status New
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#WF_EUR08"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Release", status in: "New", status out: "Released", reason: "", assign to: ""
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Link To Existing Case", status in: "Released", status out: "Linked", reason: "", assign to: ""
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Unlink", status in: "Linked", status out: "Unlinked", reason: "", assign to: ""
##    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Link To Existing Case", status in: "Unlinked", status out: "Linked", reason: "", assign to: ""
#    And I logout from application
#    Then I am on login page

#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario:  Check action Reassign for Dual Control
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
##      Dual Control extension:
##         It is impossible to run "Reassign for Dual Control" for NO-DS, NO-USD alert. Expected result: Warning + Not changed state.
##         Currency: EUR. DS: SWIFT_GB
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#WF_SWIFT_EUR09"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Reassign for Dual Control", status in: "New", status out: "New", reason: "", assign to: "admin lastname "
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#WF_DS_EUR09"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Reassign for Dual Control", status in: "New", status out: "New", reason: "", assign to: "admin lastname "
#    And I logout from application
#    Then I am on login page

#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario:  Check warning for illegal Release action
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I set variable: "MESSAGE_ID" with value: "AT#T#2019#ILLEGAL_RELEASE"
#    And I go to alert details related to message "[MESSAGE_ID]" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Release", status in: "New", status out: "New", reason: "", assign to: ""
#    And I logout from application
#    Then I am on login page

#  @DNBPLATMIG-145
#  @DNBPLATMIG-299
#  Scenario: [WLM[P1] Workflow for user with DNB WLM  Approver role. Full set of action for alert in status Reassigned for Dual Control
#    When I log into application by login: "admin" and password: "password"
#    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_WF_01" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Reassign for Dual Control", status in: "New", status out: "Reassigned for Dual Control", reason: "", assign to: "Dual Home Control"
#    And I logout from application
#    And I log into application by login: "dualcontrol" and password: "Password1"
#    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_WF_01" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Reassign for Investigation", status in: "Reassigned for Dual Control", status out: "Reassigned for Dual Control", reason: "", assign to: "Dual Home Control"
#    And I run action: "Request Block", status in: "Reassigned for Dual Control", status out: "Block Requested", reason: "", assign to: ""
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-436
#  Scenario: [WLM[P1] Alert assigned user name should not appear in approver list when Reassign for dual control action is performed
#    When I log into application by login: "dualcontrol" and password: "Password1"
#    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_DNBPLATMIG436_01" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Reassign for Dual Control"
#    And I enter value: "Dual Home Control" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I see no rows in section name: "Matching Users"
#    And I logout from application
#    Then I am on login page
#
#  @DNBPLATMIG-350
#  Scenario: [WLM[P1] DualControl workflow action enabled Role filter instead of Groups
#    When I log into application by login: "admin" and password: "password"
#    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_DNBPLATMIG350_01" and store alert ID in ALERT_IDENTIFIER
#    And I run action: "Reassign for Dual Control"
#    And I enter value: "Dual Home Control" to text field: "USER_NAME"
#    And I select value: "Prg-NR_Norway_Approver_Payment-DNB" from dropdown list with name: "GROUP_ID"
#    And I click button with label: "Search"
#    And I see at least: "1" rows in section name: "Matching Users"
#    And I logout from application
#    Then I am on login page

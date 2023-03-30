#@wlm
#@all
#@P1
#@WLM_AlertWorkflowAntiStripping
#Feature: [WLM][P1] Verification of the anti stripping
#
#  Background:
#    Given I open environment
#
#  @DNBPLATMIG-78
#  Scenario:  Verification of the anti stripping for USD alert
#    When I log into application by login: "admin" and password: "password"
#    And I go to alert details related to message "AT#T#2019#ANTISTRIPPING_FOT_NO_01" and store alert ID in ALERT_IDENTIFIER
#    And I run Request Block action
#    And I run Block action with reason ""
#    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
#    And I wait here for: "5" seconds
#    And I enter value: "Blocked payments" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
#    And I wait here for: "2" seconds
#    And I click on link with text: "Blocked payments"
#    And I select value: "ALERT_IDENTIFIER" from dropdown list with name: "COLUMN_NAME"
#    And I enter value: "[ALERT_IDENTIFIER]" to text field: "COLUMN_VALUE"
#    And I click button with label: "OK"
#    And I search value: "[ALERT_IDENTIFIER]" in field "cell_4359" in section name "List Data" and store row number in ROW_NUMBER
#    And I see value: "[ALERT_IDENTIFIER]" in row: "1" in field with header: "ALERT_IDENTIFIER" in section name: "List Data"
#
#  @DNBPLATMIG-78
#  Scenario:  Verification of the anti stripping for USD alert
#    When I log into application by login: "admin" and password: "password"
#    And I go to alert details related to message "AT#T#2019#ANTISTRIPPING_SWIFT_01" and store alert ID in ALERT_IDENTIFIER
#    And I run Request Block action
#    And I run Block action with reason ""
#    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
#    And I wait here for: "5" seconds
#    And I enter value: "Blocked payments" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
#    And I wait here for: "2" seconds
#    And I click on link with text: "Blocked payments"
#    And I select value: "ALERT_IDENTIFIER" from dropdown list with name: "COLUMN_NAME"
#    And I enter value: "[ALERT_IDENTIFIER]" to text field: "COLUMN_VALUE"
#    And I click button with label: "OK"
#    And I do not see any value in field: "ALERT_IDENTIFIER" in section name: "List Data"

#mvn clean test -Denv="http://iedc1nkmdevv0624:9081/netreveal/login.do" -DbuildNo="-1"  -Dtags="@ReadOnlyPermissionCDD_ODD" -DappVersion="7.7" -Dworkspace="" -DgridURL=http://iedc1nkmdevv0694:4445/wd/hub -Dbrowser=Chrome -DprojectName="framework"

@ignore
@REVIEW_ME

@wlm_batch
@P2
@WLMBatch_MainAlertScreen
Feature: [WLM_BATCH][P2] WLM Batch - Main Alert Screen

  Background:
    Given I open environment

  @DNBPLATMIG-1202
  Scenario: Check counters in WLM Batch Alert main screen. Customer with single alert
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_1_BATCH_000001' AND SOURCE_SYSTEM='WLM BATCH'"
    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see section with name: "PATRICK CHINAMASA - Alerts (0)"
    And I see section with name: "BO Relationships (0)"
    And I see section with name: "Matches (2) for Alert [ALERT_IDENTIFIER]"
    ##
    Then I run test for following jira stories: "DNBPLATMIG-1203"
    Then I click icon button with hint: "CDD Risk"
    And I click button with label: "Close" in popup section
    Then I clear step specific jiras
    ##
    And I select menu option: "Logout" to call screen
    Then I am on login page
#
  @DNBPLATMIG-1207,DNBPLATMIG-1205
  Scenario: Check counters in WLM Batch Alert main screen. Customer with two alerts
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_2_BATCH_000001' AND SOURCE_SYSTEM='WLM BATCH'"
    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see section with name: "PATRICK CHINAMASA - Alerts (1)"
    When I run test for following jira stories: "DNBPLATMIG-1209"
    When I click on tab with label: "PATRICK CHINAMASA - Alerts (1)"
    And I see value: "2" in column: "Number of Matches" in row: "1" in section name: "PATRICK CHINAMASA - Alerts (1)"
    And I clear step specific jiras
    And I see section with name: "BO Relationships (0)"
    And I run test for following jira stories: "DNBPLATMIG-1238"
    And I see section with name: "Matches (2) for Alert [ALERT_IDENTIFIER]"
    And I clear step specific jiras
    And I select menu option: "Logout" to call screen
    Then I am on login page

  @DNBPLATMIG-1256
  Scenario: Check mass assign and reassign action on WLM Alert
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_2_BATCH_000002' AND SOURCE_SYSTEM='WLM BATCH'"
    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see value: "Assign to me" in column: "Assigned To" in row: "1" in section name: "Open WLM Alerts"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click icon button with hint: "Assign To Me"
    Then I see value: "[LOGGED_USER_FULLNAME]" in column: "Assigned To" in row: "1" in section name: "Open WLM Alerts"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    When I click icon button with hint: "Assign To Me"
    Then I see warning containing message: "You have chosen an alert already assigned to the current user."
    When I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "admin lastname" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link with text: "admin lastname"
    And I select first value from dropdown list with name: "REASON_CODE"
    And I enter value: "AT COMMENT" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see value: "admin lastname" in column: "Assigned To" in row: "1" in section name: "Open WLM Alerts"
    And I logout from application


  @DNBPLATMIG-1288
  Scenario: I check UID in Watch List Manager View in Search for Alerts and UID column
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I click section with label: "Supplementary Attributes"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select current date to
    And I enter value: "1" to text field: "REASON_RAISED_ON_REF_ID"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click popup with hint: "UID", in row: "1" in field " REASON_RAISED_ON_REF_ID" in section name: "Matching Alerts"
    And I see following values in table in popup section
      | VALUE | FIELD NAME       | ROW NUMBER |
      | 1     | cell_DNB_WLM_UID | 1          |
    And I click button with label: "Close" in popup section
    Then I logout from application

  @DNBPLATMIG-1287
  Scenario: Check UID count inside the CDD/ODD Alert
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I click section with label: "Supplementary Attributes"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select current date to
    And I enter value: "677" to text field: "REASON_RAISED_ON_REF_ID"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on tab with part of label: "for Alert"
    And I click on link in row: "1" in field "cell_DNB_WLM_CustomerName_RealTime" in section name: "for Alert"
    And I click on tab with label: "Alerts"
    When I enter value: "CDD" to filter field: "EIM_CustomerAlerts_AllAlerts_interactiveListTable_EIM_SubjectDetAlertsList_alertID_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click on tab with label: "UID"
    And I see value: "677" in text field: "cell_DNB_CDD_AlertDetailsUID_UID"
    Then I logout from application
    Then I am on login page

  @DNBPLATMIG-2056,DNBPLATMIG-1757
  Scenario: Exclude button is disabled in WLM Batch alert detail page for Controller and Investigator user
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "DNB_AML_HMPG_WLMBatchAlerts_interactiveListTable_DNB_AML_HMPG_WLM_Status_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click on select check box in row: "1" in section id: "DNB_ListMatchestab"
    And I click button with label: "Exclude"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1652
  Scenario: EXPIRY DATE FOR WC EXCLUISION
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    When I enter value: "%bin%" to filter field: "WLM_AlertsSearchResults_interactiveListTable_WLM_AlertShortDescription_filterCell_0"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select values: "WLM Shanghai" from multi-choice list with name: "ORGUNIT_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on select check box in row: "1" in section name: "All Matches"
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    And I enter value: "Test" to text field: "CUSTOMER_NAME"
    And I enter value: "Test" to text field: "WATCHLIST_ENTRY_NAME"
    And I select value: "Finland PB" from dropdown list with name: "ORGANISATION"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed"
    And I logout from application
    Then I am on login page

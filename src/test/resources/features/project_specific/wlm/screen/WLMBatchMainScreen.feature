#mvn clean test -Denv="http://iedc1nkmdevv0624:9081/netreveal/login.do" -DbuildNo="-1"  -Dtags="@ReadOnlyPermissionCDD_ODD" -DappVersion="7.7" -Dworkspace="" -DgridURL=http://iedc1nkmdevv0694:4445/wd/hub -Dbrowser=Chrome -DprojectName="framework"
@all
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
    Then I enter text: "AT_1_BATCH_000001" in column named: "Customer ID" in section name: "WLM Batch Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    #    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_1_BATCH_000001' AND SOURCE_SYSTEM='WLM BATCH'"
    #    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see section with name: "PATRICK CHINAMASA - Alerts (0)"
    #    And I see section with name: "BO Relationships (2)"
    And I see section with name: "Matches (2) for Alert [ALERT_IDENTIFIER]"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1207
  @DNBPLATMIG-1205
  Scenario: Check counters in WLM Batch Alert main screen. Customer with two alerts
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    Then I enter text: "AT_2_BATCH_000001" in column named: "Customer ID" in section name: "WLM Batch Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    #    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_2_BATCH_000001' AND SOURCE_SYSTEM='WLM BATCH'"
    #    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see section with name: "PATRICK CHINAMASA - Alerts (1)"
    When I run test for following jira stories: "DNBPLATMIG-1209"
    When I click on tab with label: "PATRICK CHINAMASA - Alerts (1)"
    And I see value: "2" in column: "Number of Matches" in row: "2" in section name: "PATRICK CHINAMASA - Alerts (1)"
    And I clear step specific jiras
    And I see section with name: "BO Relationships (2)"
    And I run test for following jira stories: "DNBPLATMIG-1238"
    And I see section with name: "Matches (2) for Alert [ALERT_IDENTIFIER]"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1256
  Scenario: Check mass assign and reassign action on WLM Alert
    Then I am on login page
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    Then I enter text: "AT_2_BATCH_000002" in column named: "Customer ID" in section name: "WLM Batch Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    #    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "CUSTOMER_ID='AT_2_BATCH_000002' AND SOURCE_SYSTEM='WLM BATCH'"
    #    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "WLM Batch Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see value: "Assign To" in column: "Assigned To" in row: "1" in section name: "Open WLM Alerts"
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
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see value: "admin lastname" in column: "Assigned To" in row: "1" in section name: "Open WLM Alerts"
    Then I see value: "Under Investigation" in column: " STATUS_CODE" in row: "1" in section name: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-1288
  @DNBPLATMIG-2644
  Scenario: I check UID in Watch List Manager View in Search for Alerts and UID column
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I run test for following jira stories: "DNBPLATMIG-2906"
    And I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM                          | DOMAIN_ID           |
      | WLM – Employees              | DOMAIN_ID           |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
    And I clear step specific jiras
    Then I run test for following jira stories: "DNBPLATMIG-2644"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "1" to text field: "REASON_RAISED_ON_REF_ID"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching WLM Alerts"
    And I clear step specific jiras
    And I see column: "UID" in section: "Matching WLM Alerts"
    And I click popup with hint: "UID", in row: "1" in field " REASON_RAISED_ON_REF_ID" in section name: "Matching WLM Alerts"
    And I see following values in table in popup section
      | VALUE | FIELD NAME       | ROW NUMBER |
      | 1     | cell_DNB_WLM_UID | 1          |
    And I click button with label: "Close" in popup section
    Then I logout from application

  @DNBPLATMIG-1287
  Scenario: Check UID count inside the CDD/ODD Alert
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I enter value: "%A%" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click on tab with label: "UID"
    And I see value: "1" in text field: "cell_DNB_CDD_AlertDetailsUID_UID"
    Then I logout from application
    Then I am on login page

  @DNBPLATMIG-2445
  Scenario:  gender comparison information in the list called Comparison information for watchlist entry ID
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "cell_DNB_WLM_UID_1_1" in section name: "PEP Matches"
    And I see value: "GENDER" in text field: "cell_WLM_EntityFields_v47"
    Then I logout from application
    Then I am on login page

  @DNBPLATMIG-2056
  @DNBPLATMIG-1757
  Scenario: Exclude button should be visible in WLM Batch alert detail page for Controller and Investigator user
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I enter value: "%A%" to filter field: "Customer Name"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "Sanction Matches"
    And I run test for following jira stories: "DNBPLATMIG-2699"
    And I do not see tab with label: "PEP Maches"
    And I do not see tab with label: "PEP Risk Relationship evaluation"
    And I clear step specific jiras
    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1" in row: "1" in section name: "Sanction Matches"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I see success containing message: "Workflow action completed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2653
  Scenario:  gender comparison information in the list called Comparison information for watchlist entry ID
    When I log into application by login: "admin" and password: "password"
    And I run test for following jira stories: "DNBPLATMIG-2899"
    Then I click on tab with label: "WLM Alerts CDD/ODD"
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    Then I click on tab with label: "WLM Batch Alerts"
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    And I clear step specific jiras
#    When I enter value: "Retail" to filter field: "DNB_AML_HMPG_WLMBatchAlerts_interactiveListTable_DNB_AML_HMPG_WLM_CustomerCategory_filterCell_0"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    And I see any element with class: "captionspan_EIM_AlertSubjectDetailsOnWatchListDesc"
#    And I see any element with class: "captionspan_EIM_AlertSubjectDetailsSanctionedDesc"
#    And I see any element with class: "captionspan_EIM_AlertSubjectDetailsCDDRiskDesc"
    And I go to Home Page
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "Customer" to filter field: "DNB_AML_HMPG_WLMBatchAlerts_interactiveListTable_DNB_AML_HMPG_WLM_CustomerCategory_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see any element with class: "captionspan_EIM_AlertSubjectDetailsPEPDesc"
    And I see any element with class: "captionspan_EIM_AlertSubjectDetailsSELFPEPDesc"
    And I see any element with class: "captionspan_EIM_AlertSubjectDetailsOnWatchListDesc"
    And I see any element with class: "captionspan_EIM_AlertSubjectDetailsSanctionedDesc"
    And I see any element with class: "captionspan_EIM_AlertSubjectDetailsCDDRiskDesc"
    Then I logout from application
    Then I am on login page

  @DNBPLATMIG-2653
  @DNBPLATMIG-2254
  @DNBPLATMIG-1341
  Scenario: Owner Relationship in PEP relationship evaluation tab on WLM alert details page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "Charles Taylor" to text field: "SUBJECT_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I see value: "OWNER" in field: "cell_DNB_WLM_PEPRiskRelEv_RoleDesc_1" in row: "1" in section: "PEP Risk Relationship Evaluation"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I see value: "OWNER" in field: "cell_DNB_WLM_PEPRiskRelEv_RoleDesc_1" in row: "1" in section: "PEP Risk Relationship Evaluation"
    And I click on link in row: "1" in field "cell_DNB_WLM_PEPRiskRelEv_CustomerName_1" in section name: "PEP Risk Relationship Evaluation"
    And I click on tab with label: "PEP Risk Evaluation"
    And I select value: "HIGH RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I enter value: "Test Exclude" to text field: "COMMENT_TEXT"
    And I click button with label: "Update"
    And I click element by id: "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I see value: "OWNER" in field: "cell_DNB_WLM_PEPRiskRelEv_RoleDesc_1" in row: "1" in section: "PEP Risk Relationship Evaluation"
    And I see value: "Test Exclude" in field: "cell_DNB_WLM_PEPRiskRelEv_CommentText" in row: "1" in section: "PEP Risk Relationship Evaluation"
    And I see value: "HIGH_RISK" in dropdown list with name: "ROLE_PEP_TYPE"
    Then I logout from application
    Then I am on login page

  @DNBPLATMIG-2246
  @DNBPLATMIG-2722
  @DNBPLATMIG-3067
  Scenario: Owner Relationship in PEP relationship evaluation tab on WLM alert details page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "Charles Taylor" to text field: "SUBJECT_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I click on tab with part of label: "PEP Matches"
    And I click button with label: "Clear Exclusion"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I enter value: "Test Exclude" to text field: "COMMENT_TEXT"
    And I go to Home Page
    And I click on tab with label: "New Relationships To Evaluate"
    And I do not see warning containing message: "CBP-10200"
    When I enter value: "Charles Taylor" to filter field: "Related Party Name"
    And I click on link in row: "1" in field "P_CUSTOMER_SOURCE_REF_ID" in section name: "New Relationships To Evaluate"
    And I see value: "CHARLES TAYLOR" in field: "CP_CUSTOMER_NAME"
    And I see value: "12901050000" in field: "CP_CUSTOMER_SOURCE_REF_ID"
    And I select value: "HIGH RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I enter value: "Test Exclude" to text field: "COMMENT_TEXT"
    And I run test for following jira stories: "DNBPLATMIG-2688"
    And I click on link in row: "1" in field "cell_DNB_RelEvaluation_CustomerName" in section name: "Active Relationships Evaluation"
    And I click on tab with label: "PEP Risk Evaluation"
    And I see field: "CP_CUSTOMER_SOURCE_REF_ID"
    And I select value: "HIGH RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I enter value: "Test Exclude" to text field: "COMMENT_TEXT"
    And I click button with label: "Update"
    And I select menu option: "Back Office->Risk Evaluated Relationships" to call screen
    And I enter value: "12901050000" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Submit"
    And I see value: "HIGH_RISK" in field: " RISK_CLASS" in row: "1" in section: "Results"
    And I click on link in row: "1" in field " CP_CUSTOMER_SOURCE_REF_ID" in section name: "Results"
    And I click on link in row: "1" in field "cell_DNB_ActiveWLM_PEP_Alerts_AlertID_1" in section name: "Active WLM PEP Alerts"
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    And I see value: "HIGH_RISK" in dropdown list with name: "ROLE_PEP_TYPE"
    Then I logout from application
    Then I am on login page

  @DNBPLATMIG-3046
  Scenario: WLM Open Alert Assign To Me button is not working properly - status remain NEW (status:New)
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "SADDAM ABOU ALI" to filter field: "Customer Name"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click on link with text: "Assign To Me"
    And I see success containing message: "Workflow action completed."
    And I see value: "admin lastname" in field: " ASSIGNED_TO" in row: "1" in section: "Open WLM Alerts"
    And I see value: "Under Investigation" in field: " STATUS_CODE" in row: "1" in section: "Open WLM Alerts"
    And I logout from application


  @DNBPLATMIG-3046
  Scenario: WLM Open Alert Assign To Me button is not working properly - status remain NEW (status:Under Investigation)
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I enter value: "SADDAM ABOU ALI" to filter field: "Customer Name"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click on link with text: "Assign To Me"
    And I see success containing message: "Workflow action completed."
    And I see value: "WLM Batch" in field: " ASSIGNED_TO" in row: "1" in section: "Open WLM Alerts"
    And I see value: "Under Investigation" in field: " STATUS_CODE" in row: "1" in section: "Open WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click on link with text: "Assign To Me"
    And I see warning containing message: "You can only mass assign WLM alerts in a status of 'New', 'Under Investigation' or 'Linked'."
    And I logout from application

  @DNBPLATMIG-3046
  Scenario: WLM Open Alert Assign To Me button is not working properly - status remain NEW (status:Linked)
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "SADDAM ABOU ALI" to filter field: "Customer Name"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click WLM Key Action button with label: "Information Received"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click on link with text: "Assign To Me"
    And I see success containing message: "Workflow action completed."
    Then I see value: "aml controller" in field: " ASSIGNED_TO" in row: "1" in section: "Open WLM Alerts"
    And I logout from application

@all
@common
@P1
@DashboardPermissionCDD_ODD
Feature: [BASE][P1] Dashboard Permissions

  Background:
    Given I open environment

#   ########## 1989 Test Case 1 ##########
#  @DNBPLATMIG-1989
#  @DNBPLATMIG-1348
#  @DNBPLATMIG-1343
#  @DNBPLATMIG-1345
#  @DNBPLATMIG-1346
#  Scenario: Test for only "CDD - Customer Acceptance" Alerts available in Alerts dashboards
#    When I log into application by login: "cdd_dashboards" and password: "Password1"
#    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
#    And I click section with label: "Alert Attributes"
#    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
#    And I logout from application
#    Then I am on login page

########### 1991 Test Case 1 ##########
#  @DNBPLATMIG-1991
#  @DNBPLATMIG-1348
#  @DNBPLATMIG-1343
#  @DNBPLATMIG-1345
#  @DNBPLATMIG-1346
#  Scenario: Test for only "Sanctions & PEP" Alerts available in Alerts dashboards
#    When I log into application by login: "wlm_batch_dashboards" and password: "Password1"
#    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
#    And I click section with label: "Alert Attributes"
#    When I run test for following jira stories: "DNBPLATMIG-2603"
#    And I select value: "WLM - Sanctions & PEP" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-1992
  @DNBPLATMIG-1348
  @DNBPLATMIG-1343
  @DNBPLATMIG-1345
  @DNBPLATMIG-1346
  Scenario: Test for only "AML" Alerts available in Alerts dashboards
    When I log into application by login: "aml_dashboard" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I click section with label: "Alert Attributes"
    And I select value: "AML - Manual" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I logout from application
    Then I am on login page

  ########## 1996 Test Case 1 ##########
  @DNBPLATMIG-1996
  @DNBPLATMIG-1348
  @DNBPLATMIG-1343
  @DNBPLATMIG-1345
  @DNBPLATMIG-1346
  Scenario: Test for only "CDD - ODD" Alerts available in Alerts dashboards
    When I log into application by login: "odd_dashboards" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I click section with label: "Alert Attributes"
    And I select value: "CDD - ODD" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I logout from application
    Then I am on login page

    ########## Test Case 1 ##########
  @DNBPLATMIG-2403
  @DNBPLATMIG-1339
  Scenario:  DNB ODD Case Dashboard
    When I log into application by login: "test_user_oddcasedashboard" and password: "Password1"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select value: "CDD - ODD" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - Case Reason" to call screen
    And I select value: "CDD - ODD" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - WLM Lists" to call screen
    And I select value: "CDD - ODD" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I logout from application
    Then I am on login page

########## Test Case 2 ##########
  @DNBPLATMIG-2403
  @DNBPLATMIG-1339
  Scenario:  DNB CDD Case Dashboard
    When I log into application by login: "test_user_cddcasedashboard" and password: "Password1"
    And I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - Case Reason" to call screen
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I select menu option: "Dashboards->Cases dashboards->Case Overview - WLM Lists" to call screen
    And I select value: "CDD - Customer Acceptance" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_1_1_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_1_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1347
  @DNBPLATMIG-2456
  Scenario: [AC S3] DNB CDD Dashboard - Customers dashboards
    When I log into application by login: "cdd_dashboards" and password: "Password1"
    And I select menu option: "Dashboards->Customers dashboards->CDD Customer Risk Overview" to call screen
    When I run test for following jira stories: "DNBPLATMIG-2456"
    Then I see page with title: "CDD Customer Risk Overview"
    And I clear step specific jiras
    And I select value: "High" from tokenized list with name: "DNB_EIM__CddRiskSearchDash_tokenised_dropdown_DNB_EIM__CDD_CustomerDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    When I run test for following jira stories: "DNBPLATMIG-3143"
    And I select menu option: "Dashboards->Customers dashboards->CDD Customer Risk Overview" to call screen
    And I select value: "High" from tokenized list with name: "DNB_EIM__CddRiskSearchDash_tokenised_dropdown_DNB_EIM__CDD_CustomerDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
#    And I store value in field: "dc-table-column _1" in row: "1" in section id: "dcDataTable"
#    And I click on link in row: "1" in field "dc-table-column _2" in section id: "dcDataTable"
#    And I see value: "[dc-table-column _1]" in field: "CUSTOMER_SOURCE_REF_ID" in section name: "Biographical Summary"
    And I logout from application
    Then I am on login page

  #Known error for now
  @DNBPLATMIG-1344
  @DNBPLATMIG-2825
  Scenario:  DNB WLM Batch Dashboard - Sanction & PEP MIS Alerts
    When I log into application by login: "wlm_batch_dashboards" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP MIS Alerts" to call screen
    And I select value: "Norway PB" from tokenized list with name: "DNB_WLM_PEPOrganizationUnit_tokenised_dropdown_WLM_Search_PEP_ReportMIS"
    And I select value: "CUST_NO" from tokenized list with name: "DNB_WLM_PEPDataSource_tokenised_dropdown_WLM_Search_PEP_ReportMIS_select_tokenised_chosen"
    And I click button with label: "Submit"
    And I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    And I click button with label: "Clear"
    And I click button with label: "Search"
    And I see warning containing message: "You must specify CREATE DATE FROM or CREATE DATE TO in this screen."
    And I enter value: "02/06/2040" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I select value: "Unassigned" from dropdown list with name: "ASSIGNMENT_STATUS"
    And I open section with text: "Alert Attributes" if it is not opened
    And I select value: "Real Time" from multi-choice dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Active" from dropdown list with name: "WW_STATUS_ACTIVE_FLAG"
    And I select value: "Finland PB" from dropdown list with name: "WW_ORGUNIT_ID"
    And I click button with label: "Search"
#    And I see value: "1" in text field: "dcCounter1"
    And I click button with label: "Clear"
    And I enter value: "02/06/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I select value: "Batch" from multi-choice dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
#    And I see value: "284" in text field: "dcCounter1"
    And I click button with label: "Clear"
    And I select value: "Batch" from multi-choice dropdown list with name: "SOURCE_SYSTEM"
#    And I select value: "admin lastname" from multi-choice dropdown list with name: "WW_ASSIGNED_TO"
    And I enter value: "02/06/2021" to text field: "WW_CREATION_TIMESTAMP_FROM"
    And I select value: "Norway Eiendom" from dropdown list with name: "WW_ORGUNIT_ID"
    And I click button with label: "Search"
#    And I see value: "1" in text field: "dcCounter1"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2136
  Scenario: [AC S1] Check Include UID in dashboard - sanction and PEP
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    And I click button with label: "Clear"
    And I enter value: "23/06/2040" to text field: "WW_CREATION_TIMESTAMP_TO"
    And I select value: "TAYLOR,Charles" from tokenized list with name: "DNB_WLM_TFMatchData_for_PEP_San_tokenised_dropdown_EIM_AlertsDashboardSearch_1_select_tokenised_chosen"
    And I click button with label: "Search"
    And I see any element with id: "EIM__AlertsDashboard_1_crossFilterDiv"
    And I logout from application

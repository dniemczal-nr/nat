#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#

@wlm_batch
@P1
@WLMWorkflowAction
Feature: [WLM_BATCH][P1] WLM Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  Scenario: Check if assign to me/assign works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I see value: "aml analyst" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Request info"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2215
  @@DNBPLATMIG-1878
  Scenario: Check if assign to me mass action works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I go to Home Page
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I click on select check box in row: "2" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "Assign To Me"
    And I click element by id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails_1110"
    And I see alert status: "Under Investigation"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: Check if assign to me/assign/reassign works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I see value: "aml analyst" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Request info"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  Scenario: Check if Link To New/Link to Existing case works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Link To New Case"
    And I click button with label: "Save"
    And I enter value: "test 1234" to text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-1850"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I see value: "WLM" in field: "DOMAIN_CODE"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1985"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.CASE.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I clear step specific jiras
    And I see part of value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Link To Existing Case"
#    And I click button with label: "Save"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-2227"
    And I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Doubt Present        | REASON_CODE         |
      | Regrouping of Alerts | REASON_CODE         |
    And I clear step specific jiras
    And I see part of value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2190
  @DNBPLATMIG-1202
  Scenario: Check if re-open works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Confirm"
    And I click button with label: "Save"
    And I see alert status: "Confirmed"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Disprove"
    And I click button with label: "Save"
    And I see alert status: "Disproved"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1257
  @DNBPLATMIG-2733
  Scenario: Check Mass close WLM Action on Homepage
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "Under Investigation" to filter field: "DNB_AML_HMPG_WLMBatchAlerts_interactiveListTable_DNB_AML_HMPG_WLM_Status_filterCell_0"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I run test for following jira stories: "DNBPLATMIG-2195"
    And I click icon button with hint: "WLM - Batch Mass Action"
    And I select value: "Disprove" from dropdown list with name: "ACTION_CODE"
    And I select value: "Match Disproved" from dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-1814"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I clear step specific jiras
    And I see alert status: "Disproved"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching WLM Alerts"
    And I run test for following jira stories: "DNBPLATMIG-2195"
    And I hove over icon element with id: "WLM_AlertsSearchResultsWLM_MassActionWorkflows90_spanicon"
    And I click element by id: "WLM_AlertsSearchResultsWLM_MassActionWorkflowBatchWLM_MassActionWorkflows20_spanicon"
    And I select value: "Close" from dropdown list with name: "ACTION_CODE"
    And I click element by id: "WLM_MassActionWorkflowBatch_PopupWLM_SaveMassAction10_spanicon"
    And I click button with label: "Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2010
  @DNBPLATMIG-1202
  Scenario: Change Pep risk for Contact person Related customer Screen test
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    When I enter value: "CHARLES TAYLOR" to filter field: "Customer Name"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "PEP Matches"
    And I run test for following jira stories: "DNBPLATMIG-1699,DNBPLATMIG-1718"
    And I see any value in field: "cell_DNB_WLM_UID_1_1" in row: "1" in section: "DNB_PEPListMatches"
    And I clear step specific jiras
    And I select value: "PEP Exclusion List" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Low risk" from dropdown list with name: "CATEGORY"
    And I click element by id: "DNB_PEPListMatchesDNB_WLM_AlertMatchExclude_1_13_spanicon"
    And I click WLM Key Action button with label: "Match"
    And I see checkbox with name: "PEP_FLAG" is selected
    And I click button with label: "Save"
    And I see following values in dropdown field
      | VALUE     | DROPDOWN FIELD NAME |
      | High Risk | ROLE_PEP_TYPE       |
      | Low Risk  | ROLE_PEP_TYPE       |
      | NonPEP    | ROLE_PEP_TYPE       |
      | Unknown   | ROLE_PEP_TYPE       |
    When I run test for following jira stories: "DNBPLATMIG-2166"
    And I select value: "High Risk" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Accept"
    And I see alert status: "Confirmed"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Match"
    And I see checkbox with name: "SANCTIONED_FLAG" is selected
    And I click button with label: "Save"
    And I click button with label: "Accept"
    And I see alert status: "Confirmed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: Check status and key actions for WLM Batch Workflow
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I run test for following jira stories: "DNBPLATMIG-2614"
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSanctionedDesc "
    And I see value: "Yes" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsOnWatchListDesc  platformRedBackground "
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSELFPEPDesc "
    And I see value: "International PEP" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsPEPTypeDesc "
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsPEPDesc "
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I do not see value: "Connected Party" in field: "SUBJECT_CATEGORY"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
    And I click element by id: "DNB_PEPListMatchesDNB_WLM_AlertMatchExclude_1_13_spanicon"
    And I click on tab with part of label: "Sanction Matches"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click element by id: "DNB_SanctionListMatchesDNB_WLM_AlertMatchExclude_13_spanicon"
    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH_RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click element by id: "DNB_WLM_PEPRiskRelationshipEvaluation_2DNB_WLM_Update_PEP_RiskType0_spanicon"
    And I click WLM Key Action button with label: "Match"
    #    And I click on checkbox with name: "SANCTIONED_FLAG"
    And I click button with label: "Save"
    And I click button with label: "Accept"
    And I see value: "Yes" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSanctionedDesc "
    And I see value: "Yes" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsOnWatchListDesc  platformRedBackground "
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSELFPEPDesc "
    And I see value: "National PEP" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsPEPTypeDesc "
    And I see value: "Yes" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsPEPDesc "
    And I clear step specific jiras
    And I see alert status: "Confirmed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2290
  Scenario: Check if Link to Link to New Case works correctly for WLM Cases for Controller user
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see case status: "Under Investigation"
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I enter value: "BA86762" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "Internal" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click WLM Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I see value: "aml controller" in field: "ASSIGNED_TO"
    And I click WLM Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I click WLM Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I click WLM Key Action button with label: "Assign To Me"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2141
  Scenario: Check Reassign for investigation by a WLM user
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select current date to
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I run action: "Reassign for Investigation", status in: "New", status out: "New", reason: "", assign to: "admin lastname"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I see screen ID: "DNB_GenericHomePage"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-2142
#  Scenario: Check Dual Control by a WLM user
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    When I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Watch List Manager"
#    And I click button with label: "Clear"
#    And I open section with text: "Supplementary Attributes" if it is not opened
#    And I select current date to
#    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
#    And I select value: "DS_DE" from dropdown list with name: "AT_DATASOURCE_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
#    And I run action: "Reassign for Dual Control", status in: "New", status out: "New", reason: "", assign to: "admin lastname"
#    And I see success containing message: "CFG-20009 - Workflow action completed."
#    And I see screen ID: "DNB_GenericHomePage"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-2298
  Scenario: Check Reassign for investigation by a WLM user
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select current date to
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I run action: "Request Block", status in: "New", status out: "New", reason: "", assign to: "admin lastname"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I run action: "Block", status in: "New", status out: "New", reason: "", assign to: "admin lastname"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I see screen ID: "DNB_GenericHomePage"
    And I logout from application
    Then I am on login page
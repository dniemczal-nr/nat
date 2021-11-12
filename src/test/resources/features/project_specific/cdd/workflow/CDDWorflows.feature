@ignore
@REVIEW_ME

@common
@P1
@CDDWorkflowsAssign
Feature: [BASE][P1] CDD Workflow

  Background:
    Given I open environment


  @DNBPLATMIG-1254
  Scenario: CDD Workflow - Check Assign action (Status: New)
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I see alert status: "New"
    And I click Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
#    And I click on tab with label: "Alert Management"
#    And I see value: "test 1" in field: "ASSIGNED_TO"
#    And I click Key Action button with label: "Assign To Me"
#    And I see alert status: "Under Investigation"
#    And I see value: "aml analyst" in field: "ASSIGNED_TO"
#    And I click Key Action button with label: "Assign"
#    And I enter value: "test 1" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see alert status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Request Information"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2190
  Scenario: Check if re-open works correctly for CDD alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
#    And I run test for following jira stories: "DNBPLATMIG-1611"
#    And I click Key Action button with label: "Recommend to Accept"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
    And I click Key Action button with label: "Close Accept"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
#    And I clear step specific jiras
    And I click Key Action button with label: "Reopen"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I go to Home Page
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click Key Action button with label: "Link to New CDD Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click element by id: "EIM_buttonSection_1EIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    And I run test for following jira stories: "DNBPLATMIG-1624"
    And I store value in field: "CASE_NAME" in row: "1" in section name: "All Cases"
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Related Cases"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME" in row: "1" in section name: "Related Cases"
    And I click element by id: "EIM_buttonSection_14_AlertsEIM_Toolbar_Item_1687_button100_spanicon"
    And I click element by id: "EIM_buttonSection_1EIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    And I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-1611"
    And I click Key Action button with label: "Close Reject"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-1639"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I see value: "Closed - Rejected" in field: "STATUS_RESOURCE_KEY" in row: "1" in section name: "Matching Alerts"
    And I clear step specific jiras
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Reopen"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1878
  Scenario: Check if assign to me mass action works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I go to Home Page
    When I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "CDD Alerts"
    And I click on select check box in row: "2" in section name: "CDD Alerts"
    And I click icon button with hint: "Assign To Me"
    And I click element by id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails_1110_spanicon"
    And I see alert status: "Under Investigation"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1765
  Scenario: link alert to current/Existing case of CDD Alerts in Home Page
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
#    And I click Key Action button with label: "Recommend to Accept"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.ACTION.LINK"
#    And I click Key Action button with label: "Rework"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
    And I click Key Action button with label: "Recommend To Reject"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.RECOMMEND_TO_REJECT.ACTIONS"
    And I click Key Action button with label: "Rework"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I run test for following jira stories: "2212"
    And I click on tab with label: "Alert Management"
    And I clear step specific jiras
    And I store value in field: "ALERT_IDENTIFIER"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
#    And I click Key Action button with label: "Recommend to Accept"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.ACTION.LINK"
#    And I click Key Action button with label: "Rework"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
    And I click Key Action button with label: "Recommend To Reject"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.RECOMMEND_TO_REJECT.ACTIONS"
    And I click Key Action button with label: "Rework"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Related Alerts"
    And I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
#    And I click Key Action button with label: "Recommend to Accept"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.ACTION.LINK"
#    And I click Key Action button with label: "Rework"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I click Key Action button with label: "Recommend To Reject"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.ACTION.LINK"
#    And I click Key Action button with label: "Rework"
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1335
  Scenario: CDD Workflow - Check Assign action (Status: New)
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I click button with label: "Cancel"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2856
  Scenario: I check Mass Close for CDD Alerts
    When I log into application by login: "admin" and password: "password"
    # CDD Under Investigation
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_CDD_AllAlerts_MassCloseAcceptAlertDNB_AllAlerts_MassCLoseAlert1_spanicon"
    And I click element by id: "DNB_CDD_AllAlerts_MassCloseAcceptPopUpDNB_CDD_AllAlerts_MassCloseAccept_SaveMassAction10_spanicon"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    # CDD Linked - Close Accepted
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Linked" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_CDD_AllAlerts_MassCloseAcceptAlertDNB_AllAlerts_MassCLoseAlert1_spanicon"
    And I click element by id: "DNB_CDD_AllAlerts_MassCloseAcceptPopUpDNB_CDD_AllAlerts_MassCloseAccept_SaveMassAction10_spanicon"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    # CDD Linked - Close Reject
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Linked" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_CDD_AllAlerts_MassCloseRejectAlertDNB_AllAlerts_MassCLoseAlert2_spanicon"
    And I click element by id: "DNB_CDD_AllAlerts_MassCloseRejectPopUpDNB_CDD_AllAlerts_MassCloseReject_SaveMassAction10_spanicon"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    # AML New
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_AML_MassCloseAlertDNB_AllAlerts_MassCLoseAlert0_spanicon"
    And I click element by id: "DNB_AML_AllAlerts_MassClosePopUpDNB_AML_MassClose_SaveMassAction10_spanicon"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    # AML Triage
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_AML_MassCloseAlertDNB_AllAlerts_MassCLoseAlert0_spanicon"
    And I click element by id: "DNB_AML_AllAlerts_MassClosePopUpDNB_AML_MassClose_SaveMassAction10_spanicon"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    # WLM Under Investigation
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_WLM_MassCloseAlertDNB_AllAlerts_MassCLoseAlert5_spanicon"
    And I click element by id: "DNB_WLM_AllAlerts_MassClosePopUpDNB_WLM_MassClose_SaveMassAction10_spanicon"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    # ODD Under Investigation
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_ODD_MassCloseAlertDNB_AllAlerts_MassCLoseAlert3_spanicon"
    And I click element by id: "DNB_ODD_AllAlerts_MassClosePopUpDNB_ODD_MassClose_SaveMassAction10_spanicon"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    # ODD New
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_ODD_MassCloseAlertDNB_AllAlerts_MassCLoseAlert3_spanicon"
    And I click element by id: "DNB_ODD_AllAlerts_MassClosePopUpDNB_ODD_MassClose_SaveMassAction10_spanicon"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass Close Accept" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    Then I logout from application

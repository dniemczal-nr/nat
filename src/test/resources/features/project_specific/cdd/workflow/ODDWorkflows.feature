@all
@common
@P1
@ODD_Workflows
Feature: [BASE][P1] ODD Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1254
  Scenario: ODD Workflow - Check Assign action (Status: New)
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "ODD Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1826"
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "userek test" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "aml analyst" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "userek test" in field: "ASSIGNED_TO"
    And I run test for following jira stories: "DNBAPLTMIG-1922,DNBPLATMIG-2558"
    And I click Key Action button with label: "Request For Information"
    And I see value: "Investigation in Progress" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Awaiting Information"
    And I click on tab with label: "Alert Management"
    And I see value: "userek test" in field: "ASSIGNED_TO"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2190
  Scenario: Check if re-open works correctly for ODD alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "ODD Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-1762"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "aml controller" in field: "ASSIGNED_TO"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1572
  Scenario: Check if ODD SAR Section works correctly on Homepage
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "ODD SAR flagged"
    When I enter value: "New" to filter field: "Status"
    When I enter value: "Cust_Name" to filter field: "DNB_AML_HMPG_ODD_SAR_interactiveListTable_DNB_AML_HMPG_CDD_CustomerName_filterCell_0"
    When I enter value: "Alert_Identifier" to filter field: "DNB_AML_HMPG_ODD_SAR_interactiveListTable_DNB_AML_HMPG_CDD_AlertIdentifier_filterCell_0"
    When I enter value: "Cust_Id" to filter field: "DNB_AML_HMPG_ODD_SAR_interactiveListTable_DNB_AML_HMPG_CDD_CustomerId_filterCell_0"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2290
  Scenario: Check if Link to Link to New Case works correctly for ODD Cases for Investigator user
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I run test for following jira stories: "DNBPLATMIG-2583,DNBPLATMIG-2876"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I select value: "Rolf Fred Hatledal, AB Number: BA86762" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "Internal" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see case status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I see value: "Aml Investigator" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1922
  Scenario: Updated reason codes for ODD alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "ODD Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Close"
    And I see value: "Customer Accepted" in dropdown list with name: "REASON_CODE"
    And I see value: "Customer outside of strategy" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Red flag identified" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2894
  Scenario: Assign To Me action in status New for Manual ODD Employee
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click icon button with hint: "Create New Alert"
    And I select value: "ODD - Employee" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "Test1234" to text field: "ALERT_TEXT"
    And I click button with label: "Continue"
    And I enter value: "123" to text field: "ALERT_SCORE"
    And I enter value: "01/09/2033" to text field: "DUE_DATE"
    And I click button with label: "Save"
    And I do not see button with label: "Assign To Me"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2324
  Scenario: Customer is implicated automatically on case created on ODD alert
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "ODD Alerts"
    When I enter value: "Under Investigation" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section name: "Customers"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2856
  @DNBPLATMIG-2745
  @DNBPLATMIG-3099
  Scenario: [AC S2][AC S3] I check Mass Close for ODD Alerts (All Alerts)
    Then I am on login page
    When I log into application by login: "odd_dnb" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "ODD - Close"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_ODD_AllAlerts_MassClosePopUpDNB_ODD_MassClose_SaveMassAction10_spanicon"
    And I see success containing message: "Workflow action completed."
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    When I run test for following jira stories: "DNBPLATMIG-3099"
    Then I see value: "Closed" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Matching Alerts"
    And I see value: "DNB ODD" in field: " ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    And I clear step specific jiras
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass - Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I run test for following jira stories: "DNBPLATMIG-2745"
    And I see value: "Closed" in field: "cell_EIM_AuditToStatus" in row: "1" in section name: "Audit Log"
    And I clear step specific jiras
    # ODD New
    Then I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "ODD - Close"
    And I select value: "Customer Accepted" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_ODD_AllAlerts_MassClosePopUpDNB_ODD_MassClose_SaveMassAction10_spanicon"
    And I see success containing message: "Workflow action completed."
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    When I run test for following jira stories: "DNBPLATMIG-3099"
    Then I see value: "Closed" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Matching Alerts"
    And I see value: "DNB ODD" in field: " ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    And I clear step specific jiras
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Mass - Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I run test for following jira stories: "DNBPLATMIG-2745"
    And I see value: "Closed" in field: "cell_EIM_AuditToStatus" in row: "1" in section name: "Audit Log"
    And I clear step specific jiras
    Then I logout from application

  @DNBPLATMIG-1878
  Scenario: Check if assign to me mass action works correctly for ODD alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "ODD Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "ODD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I go to Home Page
    Then I click on tab with label: "ODD Alerts"
    When I enter value: "New" to filter field: "Status"
    And I run test for following jira stories: "DNBPLATMIG-1610"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click on select check box in row: "2" in section name: "ODD Alerts"
    And I clear step specific jiras
    And I click icon button with hint: "Assign To Me"
    And I click element by id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails_1110_spanicon"
    And I see alert status: "Under Investigation"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

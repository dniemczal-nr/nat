@all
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
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "test 1" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I see value: "aml analyst" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "test 1" in field: "ASSIGNED_TO"
    And I run test for following jira stories: "DNBAPLTMIG-1922"
    And I click Key Action button with label: "Request For Information"
    And I see value: "Investigation in Progress" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Awaiting Information"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1878
  Scenario: Check if assign to me mass action works correctly for CDD alerts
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
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1922
  Scenario: Updated reason codes for CDD alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Close Accept"
    And I see value: "Customer Accepted" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Red flag identified" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I click Key Action button with label: "Recommend To Reject"
    And I click button with label: "Save"
    And I see alert status: "Recommend To Reject"
    And I click Key Action button with label: "Close Reject"
    And I see value: "Customer Accepted" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Red flag identified" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3031
  Scenario: Key Action "Request for information" has to be removed from CDD Employee in status new
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Employee" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD.ALERT.STATUS.NEW.ACTIONS"
    Then I logout from application

  @DNBPLATMIG-3065
  Scenario: Create Case: Narrative field should be pre-populated with comment from investigator (CDD)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "4" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Assign to dnb_norwegian_aml_investigator" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on tab with label: "Audit Log"
    And I see value: "Assign to dnb_norwegian_aml_investigator" in field: "cell_EIM_AuditComment" in row: "1" in section: "Audit Log"
    And I logout from application
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I click Key Action button with label: "Link To New Case"
    Then I see value: "Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    Then I see value: "Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    And I click icon button with hint: "Create New Case"
    Then I do not see any value in field: "CASE_NARRATIVE" in section name: "Create Case"
    Then I logout from application

  @DNBPLATMIG-3136
  Scenario: Created a Case on WLM alert, but the Customer is not Implicated automatically (Link to New Case)
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    Then I logout from application

  @DNBPLATMIG-3136
  Scenario: Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Current Case with main Customer)
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new AML Case with narrativeCase: "test", type: "WLM - Sanctions & PEP", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "* "
    And I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Current Case"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    Then I logout from application

  @DNBPLATMIG-3136
  Scenario: Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Current Case without main Customer)
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new AML Case with narrativeCase: "test", type: "WLM - Sanctions & PEP", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer with customer id: "* "
    And I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I store value in field: "SUBJECT_NAME" in section name: "Subject Details"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Current Case"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[SUBJECT_NAME]" to filter field: "Name"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    Then I logout from application

  @DNBPLATMIG-3136
  @DNBPLATMIG-3165
  Scenario: Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Existing Case)
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new AML Case with narrativeCase: "test", type: "WLM - Sanctions & PEP", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    Then I logout from application


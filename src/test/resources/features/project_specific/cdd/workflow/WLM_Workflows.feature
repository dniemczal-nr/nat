#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@wlm_batch
@P1
@WLMWorkflowAction
Feature: [WLM_BATCH][P1] WLM Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  @DNBPLATMIG-2448
  Scenario: Check if assign to me/assign works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-2448"
    And I see value: "Country/Place of Birth:" in field: "WLM_SubjectAlertDetails_Section_EimInt_v47__DNB_EIM_SubjectAlertDetails_COB_POB"
    And I see value: "Country of Residence:" in field: "WLM_SubjectAlertDetails_Section_EimInt_v47__DNB_EIM_SubjectAlertDetails_CountryOfResidence_Personal"
    And I see value: "Residence in Foreign Country:" in field: "WLM_SubjectAlertDetails_Section_EimInt_v47__DNB_EIM_SubjectAlertDetails_ResidensInForeign_Personal"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I click on tab with label: "Alert Management"
    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    #    And I click WLM Key Action button with label: "Assign To Me"
    #    And I clear step specific jiras
    #    And I see alert status: "Under Investigation"
    #    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION_AFTER_ASSIGN_TO.ACTIONS"
    #    And I see value: "aml analyst" in field: "ASSIGNED_TO_NAME"
    #    And I click WLM Key Action button with label: "Assign"
    #    And I enter value: "test 1" to text field: "USER_NAME"
    #    And I click button with label: "Search"
    #    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    #    And I click button with label: "Save"
    #    And I see alert status: "Under Investigation"
    #    And I see value: "test 1" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1922"
    And I click WLM Key Action button with label: "Request For Information"
    And I see value: "Investigation in Progress" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Awaiting Information"
    #    And I click WLM Key Action button with label: "Assign To Me"
    #    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2215
  @DNBPLATMIG-1878
  @DNBPLATMIG-2720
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
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Under Investigation"
    And I run test for following jira stories: "DNBPLATMIG-2720"
    And I click button with label: "Audit"
    And I see value: "Assign To Me (Mass Action)" in dropdown list with name: "DNB_ACTION"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: Check if assign to me/assign works correctly for WLM alerts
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
  @DNBPLATMIG-2154
  Scenario: Check if Link To New/Link to Existing case works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Link To New Case"
    And I select value: "Cash" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE                           | DROPDOWN FIELD NAME |
      | Large cash deposit amount(s)    | DOM_REP_REASON_CODE |
      | Large cash withdrawal amount(s) | DOM_REP_REASON_CODE |
      | Large volume of cash deposits   | DOM_REP_REASON_CODE |
      | Multiple cash deposits          | DOM_REP_REASON_CODE |
      | Multiple cash withdrawals       | DOM_REP_REASON_CODE |
      | Unusual foreign exchange        | DOM_REP_REASON_CODE |
    And I select value: "Cheque" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE                                   | DROPDOWN FIELD NAME |
      | Large cheque transaction amount(s)      | DOM_REP_REASON_CODE |
      | Large volume of cheque transactions     | DOM_REP_REASON_CODE |
      | Multiple cheques from different sources | DOM_REP_REASON_CODE |
    And I select value: "Deposits" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Deposit(s) from high risk country | DOM_REP_REASON_CODE |
      | Multiple Branches                 | DOM_REP_REASON_CODE |
      | Unusual safe deposit box activity | DOM_REP_REASON_CODE |
      | Unusually high deposit amount(s)  | DOM_REP_REASON_CODE |
      | Unusually high deposit volume     | DOM_REP_REASON_CODE |
    And I select value: "Other" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Intended Use breach | DOM_REP_REASON_CODE |
      | Tip off             | DOM_REP_REASON_CODE |
    And I select value: "Suspicious Presentation" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE                                        | DROPDOWN FIELD NAME |
      | Branch distant from customer address         | DOM_REP_REASON_CODE |
      | Customer reluctant to provide information    | DOM_REP_REASON_CODE |
      | Identification concerns                      | DOM_REP_REASON_CODE |
      | Incomplete/Inconsistent customer information | DOM_REP_REASON_CODE |
      | Suspicious behaviour                         | DOM_REP_REASON_CODE |
    And I click button with label: "Cancel"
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
    And I see part of value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1257
  @DNBPLATMIG-2690
  Scenario: Check Mass close WLM Action on Homepage
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click icon button with hint: "Home"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    When I enter value: "Under Investigation" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "WLM - Batch Mass Action"
    When I run test for following jira stories: "DNBPLATMIG-1922"
    And I select value: "Close" from dropdown list with name: "ACTION_CODE"
    And I see value: "Closed Without Investigation" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Duplicate Alert" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Save" in popup section
    And I clear step specific jiras
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I run test for following jira stories: "DNBPLATMIG-1814"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I clear step specific jiras
    And I see alert status: "Closed"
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

  @DNBPLATMIG-1922
  Scenario: Updated reason codes for WLM alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    When I enter value: "pep" to filter field: "Detection Rule"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Close"
    And I see value: "Closed Without Investigation" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Duplicate Alert" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I run test for following jira stories: "DNBPLATMIG-2431"
    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I clear step specific jiras
    And I click WLM Key Action button with label: "Match"
    And I see value: "Match found" in dropdown list with name: "REASON_CODE"
    And I see value: "Other" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I select value: "Self Declared Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I click WLM Key Action button with label: "Disprove"
    And I see value: "More information needed" in dropdown list with name: "REASON_CODE"
    And I see value: "Not the same person/entity/vessel" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2617
  Scenario: WLM Case: Re open button should not appear twice for Closed WLM case
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2948
  Scenario: WLM Case: Workflow actions with WLM RT payments permissions
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    #    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I select value: "Reassign for Dual Control" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I enter value: "%admin lastname%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_DNB_WLM_AlertDCApproverNameResults" in section name: "Matching Users"
    And I click icon button with hint: "[Alt+B] Back"
    And I see alert status: "Reassigned for Dual Control"
    And I select value: "Release" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I click icon button with hint: "[Alt+B] Back"
    And I see alert status: "Released"
    And I run test for following jira stories: "DNBPLATMIG-2975,DNBPLATMIG-2976"
    And I click element by id: "dd-trigger"
    And I see any element with id: "home.page"
    And I click on tab with label: "WLM Payments"
    And I see following values in table in section with following name
      | VALUE        | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Assign To Me | ASSIGNED_TO | 1          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 2          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 3          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 4          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 5          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 6          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 7          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 8          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 9          | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 10         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 11         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 12         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 13         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 14         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 15         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 16         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 17         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 18         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 19         | WLM Payments |
      | Assign To Me | ASSIGNED_TO | 20         | WLM Payments |
    And I see following values in table in section with following name
      | VALUE | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | New   | STATUS_NAME | 1          | WLM Payments |
      | New   | STATUS_NAME | 2          | WLM Payments |
      | New   | STATUS_NAME | 3          | WLM Payments |
      | New   | STATUS_NAME | 4          | WLM Payments |
      | New   | STATUS_NAME | 5          | WLM Payments |
      | New   | STATUS_NAME | 6          | WLM Payments |
      | New   | STATUS_NAME | 7          | WLM Payments |
      | New   | STATUS_NAME | 8          | WLM Payments |
      | New   | STATUS_NAME | 9          | WLM Payments |
      | New   | STATUS_NAME | 10         | WLM Payments |
      | New   | STATUS_NAME | 11         | WLM Payments |
      | New   | STATUS_NAME | 12         | WLM Payments |
      | New   | STATUS_NAME | 13         | WLM Payments |
      | New   | STATUS_NAME | 14         | WLM Payments |
      | New   | STATUS_NAME | 15         | WLM Payments |
      | New   | STATUS_NAME | 16         | WLM Payments |
      | New   | STATUS_NAME | 17         | WLM Payments |
      | New   | STATUS_NAME | 18         | WLM Payments |
      | New   | STATUS_NAME | 19         | WLM Payments |
      | New   | STATUS_NAME | 20         | WLM Payments |
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2835
  Scenario: WLM Case: Related case tab, user is directed to the case detail screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I store value in field: "CASE_NAME" in row: "1" in section name: "Matching Cases"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I click on tab with part of label: "Related Cases (3)"
    And I click icon button with hint: "Link another case to this case"
    And I enter value: "%0%" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click on link in row: "1" in field "ASSOC_CASE_NAME" in section name: "Related Cases (3)"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME" in row: "1" in section name: "Related Cases"
    And I click on link in row: "1" in field "ASSOC_CASE_NAME" in section name: "Related Cases (3)"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I logout from application
    Then I am on login page

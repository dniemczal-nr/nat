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
  Scenario: Check if assign to me/assign works correctly for WLM alerts (admin)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I enter value: "Norway PM" to filter field: "Organization Unit"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-2448"
    And I see value: "Country/Place of Birth:" in field: "WLM_SubjectAlertDetails_Section_EimInt_v47__DNB_EIM_SubjectAlertDetails_COB_POB"
    And I see value: "Country of Residence:" in field: "WLM_SubjectAlertDetails_Section_EimInt_v47__DNB_EIM_SubjectAlertDetails_CountryOfResidence_Personal"
    And I see value: "Residence in Foreign Country:" in field: "WLM_SubjectAlertDetails_Section_EimInt_v47__DNB_EIM_SubjectAlertDetails_ResidensInForeign_Personal"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I click on tab with label: "Alert Management"
    And I see value: "userek test" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    #    And I click WLM Key Action button with label: "Assign To Me"
    #    And I clear step specific jiras
    #    And I see alert status: "Under Investigation"
    #    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION_AFTER_ASSIGN_TO.ACTIONS"
    #    And I see value: "aml analyst" in field: "ASSIGNED_TO_NAME"
    #    And I click WLM Key Action button with label: "Assign"
    #    And I enter value: "userek test" to text field: "USER_NAME"
    #    And I click button with label: "Search"
    #    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    #    And I click button with label: "Save"
    #    And I see alert status: "Under Investigation"
    #    And I see value: "userek test" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1922"
    And I click WLM Key Action button with label: "Request For Information"
    And I see value: "Investigation in Progress" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  Scenario: Check if assign to me/assign works correctly for WLM alerts (aml_analyst)
    Then I am on login page
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "Norway PM" to filter field: "Organization Unit"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "userek test" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I see value: "aml analyst" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "userek test" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: Check if assign to me/assign works correctly for WLM alerts (aml_controller)
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    When I run test for following jira stories: "DNBPLATMIG-2679"
    And I do not see tab with label: "BO Relationship"
    And I clear step specific jiras
    And I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-2455"
    And I click on tab with label: "UID"
    And I see any element with id: "DNB_WLM_AlertDetailsUID_listTable"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%WLM Batch%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I see value: "WLM Batch" in field: "ASSIGNED_TO_NAME"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    And I see value: "aml controller" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%WLM Batch%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I see value: "WLM Batch" in field: "ASSIGNED_TO_NAME"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Awaiting Information"
    And I click WLM Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  Scenario: [AC S1] Check workflow actions
    Then I am on login page
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "Hanna GRONKIEWICZ WALTZ" to text field: "SUBJECT_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I run test for following jira stories: "DNBPLATMIG-1620"
#    When I enter value: "New" to filter field: "Status"
#    And I clear step specific jiras
#    And I enter value: "%A%" to filter field: "Customer Name"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "WLMbatch Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I click WLM Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-1916"
    And I click WLM Key Action button with label: "Disprove"
    And I clear step specific jiras
    Then I see warning containing message: "Could not execute Disprove workflow action. All hits shoud be excluded as Not PEP/Not Self PEP/Not Sanctioned/More Information needed list."
    And I select value: "Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Same person" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 1" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click button with label: "Disprove"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-2998"
    And I click on tab with label: "Alert Management"
    And I see alert status: "Disproved"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I store value in field: "CLOSED_ON"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-2273"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click element with label: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH RISK" in row: "1" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Update"
    Then I click WLM Key Action button with label: "Match"
    And I see selected radio button with id: "WLM__ReasonCommentFlags__WLM__PEP"
    And I see html attribute: disabledButton in radio button with name: "PEP_FLAG"
    And I see html attribute: disabledButton in radio button with name: "SANCTIONED_FLAG"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Confirmed"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"
    When I run test for following jira stories: "DNBPLATMIG-1199"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  @DNBPLATMIG-2154
    @DNBPLATMIG-2917
  Scenario: [AC S1] Check if Link To New/Link to Existing case works correctly for WLM alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I run test for following jira stories: "DNBPLATMIG-2899"
    Then I click on tab with label: "WLM Batch Alerts"
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    Then I click on tab with label: "WLM Alerts CDD/ODD"
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    And I clear step specific jiras
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Link To New Case"
    And I select value: "Cash" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    When I run test for following jira stories: "DNBPLATMIG-2917"
    And I see following values in dropdown field
      | VALUE                           | DROPDOWN FIELD NAME |
      | Large cash deposit amount(s)    | DOM_REP_REASON_CODE |
      | Large cash withdrawal amount(s) | DOM_REP_REASON_CODE |
      | Large volume of cash deposits   | DOM_REP_REASON_CODE |
      | Multiple cash deposits          | DOM_REP_REASON_CODE |
      | Multiple cash withdrawals       | DOM_REP_REASON_CODE |
      | Unusual foreign exchange        | DOM_REP_REASON_CODE |
    And I clear step specific jiras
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
    And I click button with label: "Save"
    And I enter value: "test 1234" to text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-1850"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I see value: "WLM - Sanctions & PEP" in field: "DOMAIN_CODE"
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
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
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
  @DNBPLATMIG-2828
  @DNBPLATMIG-2733
  @DNBPLATMIG-2410
  Scenario: Check Mass close WLM Action on Homepage
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "Under Investigation" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "WLM - Batch Mass Action"
    When I run test for following jira stories: "DNBPLATMIG-1922"
    And I select value: "Mass Close" from dropdown list with name: "ACTION_CODE" in popup section
    And I see value: "Closed Without Investigation" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Duplicate Alert" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Save" in popup section
    And I clear step specific jiras
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I run test for following jira stories: "DNBPLATMIG-1814"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I clear step specific jiras
    And I see alert status: "Closed"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-1257
#  @DNBPLATMIG-2690
#  @DNBPLATMIG-2828
#  @DNBPLATMIG-2733
#  @DNBPLATMIG-2410
#  Scenario: Check Mass close WLM Action on Homepage (Third Party)
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    Then I click on tab with label: "WLM Batch Alerts"
#    And I do not see tab with label: "Best Matches"
#    When I enter value: "New" to filter field: "Status"
#    When I enter value: "Contact Person" to filter field: "Customer Category"
#    And I see value: "Contact Person" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "WLM Batch Alerts"
#    When I enter value: "Third Party" to filter field: "Customer Category"
#    And I see value: "Third Party" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "WLM Batch Alerts"
#    When I enter value: "C" to filter field: "Customer Category"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
#    And I store value in field: "CUSTOMER_ID" in row: "1" in section name: "WLM Batch Alerts"
#    And I store value in field: "CREATION_TIMESTAMP" in row: "1" in section name: "WLM Batch Alerts"
#    And I store value in field: "ASSIGNED_TO" in row: "1" in section name: "WLM Batch Alerts"
#    And I store value in field: "STATUS_NAME " in row: "1" in section name: "WLM Batch Alerts"
#    And I store value in field: "ORG_UNIT" in row: "1" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    And I see part of value: "[ALERT_IDENTIFIER]" in field: "main-content"
#    And I see value: "[CUSTOMER_ID]" in field: "CUSTOMER_ID"
#    And I click on tab with label: "Alert Management"
#    And I see value: "[CREATION_TIMESTAMP]" in field: "CREATION_TIMESTAMP"
#    And I see value: "[ASSIGNED_TO]" in field: "ASSIGNED_TO_NAME"
#    And I see value: "[STATUS_NAME]" in field: "STATUS_NAME"
#    And I see value: "[ORG_UNIT]" in field: "ORGANIZATION_NAME"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I click icon button with hint: "Home"
#    And I click on tab with label: "WLM Batch Alerts"
#    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
#    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
#    And I click icon button with hint: "WLM - Batch Mass Action"
#    And I select value: "Close" from dropdown list with name: "ACTION_CODE"
#    And I click button with label: "Save" in popup section
#    When I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Generic"
#    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
#    And I run test for following jira stories: "DNBPLATMIG-1814"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
#    And I clear step specific jiras
#    And I see alert status: "Closed"
#    And I run test for following jira stories: "DNBPLATMIG-2733"
#    When I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Generic"
#    And I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
#    And I open section with text: "Supplementary Attributes" if it is not opened
#    And I select value: "Contact Person" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
#    And I click button with label: "Search"
#    And I see value: "Contact Person" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Customers"
#    And I see value: "Contact Person" in field: "CUSTOMER_CATEGORY_DESC"
#    And I see value: "Contact Person" in field: "CUSTOMER_CATEGORY"
#    When I select menu option: "Group Work->All Alerts" to call screen
#    And I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
#    And I select value: "Third Party" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
#    And I click button with label: "Search"
#    And I see value: "Third Party" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
#    And I select View with name: "Generic"
#    And I click button with label: "Clear"
#    And I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
#    And I select value: "Contact Person" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
#    And I click button with label: "Search"
#    And I see value: "Contact Person" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
#    And I select value: "Third Party" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
#    And I click button with label: "Search"
#    And I see value: "Third Party" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
#    And I select View with name: "Watch List Manager"
#    And I clear step specific jiras
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1] WLM PEP & Sanctions alerts - workflow changes
    When I log into application by login: "wlm_batch" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "Hanna GRONKIEWICZ WALTZ" to text field: "SUBJECT_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
#    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "SOURCE_SYSTEM='WLM BATCH' AND WW_DOMAIN_CODE='WLM_PEP'"
    And I click button with label: "Search"
#    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "Matching WLM Alerts"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "WLMbatch Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see alert status: "Awaiting Information"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I click WLM Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-1916,DNBPLATMIG-2998"
    And I click WLM Key Action button with label: "Disprove"
    Then I see warning containing message: "Could not execute Disprove workflow action. All hits shoud be excluded as Not PEP/Not Self PEP/Not Sanctioned/More Information needed list."
    And I clear step specific jiras
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Same person" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 1" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click button with label: "Disprove"
    And I click button with label: "Save"
    And I see alert status: "Disproved"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I click element with label: "Alert Management"
    And I store value in field: "CLOSED_ON"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "allWlmAlerts.ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
#    When I select value: "ALERT_IDENTIFIER" from "SELECT_FIRST_ALERT_IDENTIFIER_ALERT_HEADER" where "SOURCE_SYSTEM='WLM BATCH' AND WW_DOMAIN_CODE='WLM_PEP'"
    And I click button with label: "Search"
    And I enter value: "sanctions" to filter field: "Detection Check"
#    Then I enter text: "[ALERT_IDENTIFIER]" in column named: "Alert Identifier" in section name: "Matching WLM Alerts"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "Sanction Matches"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    When I run test for following jira stories: "DNBPLATMIG-2273"
    Then I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I see alert status: "Confirmed"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1922
  Scenario: Updated reason codes for WLM alerts
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "AT_2_BATCH_000004"
    And I click element with label: "Alerts"
    And I enter value: "WLM - Sanctions & PEP" to filter field: "Type/Sub-Type"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "All Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    When I enter value: "pep" to filter field: "Detection Rule"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Close"
    And I see value: "Closed Without Investigation" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Duplicate Alert" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I run test for following jira stories: "DNBPLATMIG-2431"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-2699"
    And I do not see any element with label: "PEP Risk Relationship Evaluation"
    And I clear step specific jiras
    And I click WLM Key Action button with label: "Match"
    And I see value: "Match found" in dropdown list with name: "REASON_CODE"
    And I see value: "Other" in dropdown list with name: "REASON_CODE"
    And I click button with label: "Cancel"
    And I select value: "Not sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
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
    And I create new Case with narrativeCase: "test", type: "WLM - Sanctions & PEP", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I go to Case with id: "[CASE_NAME]"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2835
  Scenario: WLM Case: Related case tab, user is directed to the case detail screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "WLM - Sanctions & PEP", organizationUnit: "Norway LC"
    And I store value in field: "CASE_NAME"
    And I create new Case with narrativeCase: "test2", type: "WLM - Sanctions & PEP", organizationUnit: "Norway LC"
    And I select menu option: "Group Work->All Cases" to call screen
    And I go to Case with id: "[CASE_NAME]"
    And I click on tab with part of label: "Related Cases"
    And I click icon button with hint: "Link another case to this case"
    And I enter value: "* " to text field: "CASE_IDENTIFIER"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I select value: "Norway LC" from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click on link in row: "1" in field "ASSOC_CASE_NAME" in section name: "Related Cases (1)"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME" in row: "1" in section name: "Related Cases (1)"
    And I click on link in row: "1" in field "ASSOC_CASE_NAME" in section name: "Related Cases (1)"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-2940
#  Scenario: [AC S2] Check Columns: Identification_Type, Identification_Numbers and Identification_Country Visibility from UKSANC List in Worldcheck.
#    Then I am on login page
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Watchlist Manager->Lists->Worldcheck" to call screen
#    And I enter value: "UKSANC" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
#    And I click button with label: "List Name: UKSANC"

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  Scenario: Check if Link To New/Link to Existing case works correctly for WLM alerts (aml norwegian)
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click WLM Key Action button with label: "Link To New Case"
    And I click button with label: "Save"
    And I enter value: "test 1234" to text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-1850"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I see value: "WLM - Sanctions & PEP" in field: "DOMAIN_CODE"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1985"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.CASE.ALTINN_STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I clear step specific jiras
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Link To Existing Case"
#    And I click button with label: "Save"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I run test for following jira stories: "DNBPLATMIG-2227"
    And I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Doubt Present        | REASON_CODE         |
      | Regrouping of Alerts | REASON_CODE         |
    And I click button with label: "Save"
    And I clear step specific jiras
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I see alert status: "Linked"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page

#    Requirement has changed !!!
#  @DNBPLATMIG-2190
#  @DNBPLATMIG-1202
#  Scenario: Check if re-open works correctly for WLM alerts
#    Then I am on login page
#    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    And I click WLM Key Action button with label: "Assign To Me"
#    And I see alert status: "Under Investigation"
#    And I click WLM Key Action button with label: "Confirm"
#    And I click button with label: "Save"
#    And I see alert status: "Confirmed"
#    And I click WLM Key Action button with label: "Reopen"
#    And I click button with label: "Save"
#    And I see alert status: "Under Investigation"
#    And I click WLM Key Action button with label: "Disprove"
#    And I click button with label: "Save"
#    And I see alert status: "Disproved"
#    And I click WLM Key Action button with label: "Reopen"
#    And I click button with label: "Save"
#    And I see alert status: "Under Investigation"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-2820
  Scenario: Case linking when selected the Link to Existing case key action on a WLM alert
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I select current date to
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Link To Existing Case"
#    And I click button with label: "Save"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I see section with name: "Case Details"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2167
  Scenario: Check comments in Audit Logs for WLM Batch alert
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    Then I click on tab with label: "WLM Alerts CDD/ODD"
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click on tab with label: "Audit Logs"
    And I click WLM Key Action button with label: "Assign To Me"
    And I see value: "Assign To Me" in field: "cell_WLM_actionDescription_New_47" in row: "1" in section name: "Audit Logs"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I see value: "Assign" in field: "cell_WLM_actionDescription_New_47" in row: "1" in section name: "Audit Logs"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2998
  Scenario: [AC S1] Missing Closed on date for WLM alerts
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Close"
    And I enter value: "Close Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see alert status: "Closed"
    And I store value in field: "CLOSED_ON"
    And I see value: "[CLOSED_ON]" in field: "CLOSED_ON"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see alert status: "Under Investigation"
    And I logout from application

  @DNBPLATMIG-2856
  Scenario: I check Mass Close for WLM Batch Alerts (All Alerts)
    When I log into application by login: "admin" and password: "password"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "WLM - Close"
    And I click element by id: "DNB_WLM_AllAlerts_MassClosePopUpDNB_WLM_MassClose_SaveMassAction10_spanicon"
    And I see success containing message: "Workflow action completed."
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    And I see value: "Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    Then I logout from application

  @DNBPLATMIG-2819
  Scenario: Test for blank option available under Case reason dropdown
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "* " to text field: "CASE_IDENTIFIER"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I see screen ID: "DNB_WLM__SelectReasonCommentFlags"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "* " to text field: "CASE_IDENTIFIER"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I see screen ID: "DNB_WLM__SelectReasonCommentFlags"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2215
  @DNBPLATMIG-1878
  @DNBPLATMIG-2720
  Scenario: Check if assign to me mass action works correctly for WLM alerts (admin)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I click element with label: "WLM Alerts CDD/ODD"
    And I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "WLM Alerts CDD/ODD"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I go to Home Page
    Then I click on tab with label: "WLM Alerts CDD/ODD"
    When I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Alerts CDD/ODD"
    And I click on select check box in row: "2" in section name: "WLM Alerts CDD/ODD"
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
    And I see value: "Assign To Me (Mass Action)" in dropdown list with name: "DNB_ACTION_ALERT"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page



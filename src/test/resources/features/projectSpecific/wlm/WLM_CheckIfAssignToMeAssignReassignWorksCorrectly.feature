#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"

@all
@wlm_batch
@wlm
@P1
@WLMWorkflowAction
Feature: [WLM_BATCH][P1] WLM - Check if assign to me/assign/reassign works correctly

  Background:
    Given I open environment

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: [DNBPLATMIG-2166][DNBPLATMIG-2102] Validation for WLM alerts - dnb_norwegian_aml_controller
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
    Then I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%WLM Batch%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    When I click on tab with label: "Alert Management"
    Then I see value: "WLM Batch" in field: "pairRight fieldspan_WLM_assignedToName"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    And I see value: "aml controller" in field: "pairRight fieldspan_WLM_assignedToName"
    When I click WLM Key Action button with label: "Assign"
    And I enter value: "%WLM Batch%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see value: "WLM Batch" in field: "pairRight fieldspan_WLM_assignedToName"
    When I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see alert status: "Awaiting Information"
    And I logout from application

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  @DNBPLATMIG-2448
  Scenario: [DNBPLATMIG-1254][DNBPLATMIG-1832][DNBPLATMIG-1202][DNBPLATMIG-2448] Validation for WLM alerts - admin
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I enter value: "Norway PM" to filter field: "Organization Unit"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    Then I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-2448"
    Then I see value: "Country/Place of Birth:" in field: "pairLeft captionspan_DNB_EIM_SubjectAlertDetails_COB_POB"
    And I see value: "Country of Residence:" in field: "pairLeft captionspan_DNB_EIM_SubjectAlertDetails_CountryOfResidence_Personal"
    And I see value: "Residence in Foreign Country:" in field: "pairLeft captionspan_DNB_EIM_SubjectAlertDetails_ResidensInForeign_Personal"
    When I am getting Alert ID from main content on Alert Details Page
    And I logout from application

  @DNBPLATMIG-1254
    @DNBPLATMIG-1832
    @DNBPLATMIG-1202
    @DNBPLATMIG-2448
    @DNBPLATMIG-1759
  Scenario Outline: [DNBPLATMIG-1254][DNBPLATMIG-1832][DNBPLATMIG-1202][DNBPLATMIG-2448][DNBPLATMIG-1759] Assigning to <assignedToUser>
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign"
    And I fulfill Search EIM User page with user: "<assignedToUser>"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.UNDER_INVESTIGATION.ACTIONS"
    When I click on tab with label: "Alert Management"
    Then I see value: "<assignedToUser>" in field: "pairRight fieldspan_WLM_assignedToName"
    And I logout from application

    Examples:
      | assignedToUser |
      | userek test    |

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  @DNBPLATMIG-2448
  @DNBPLATMIG-1737
  @DNBPLATMIG-1922
  Scenario: [DNBPLATMIG-1254][DNBPLATMIG-1832][DNBPLATMIG-1202][DNBPLATMIG-2448][DNBPLATMIG-1737][DNBPLATMIG-1922] Request For Information key action
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click WLM Key Action button with label: "Request For Information"
    Then I see value: "Investigation in Progress" in dropdown list with name: "REASON_CODE"
    When I click button with label: "Save"
    Then I see alert status: "Awaiting Information"
    And I logout from application

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  Scenario: [DNBPLATMIG-1254][DNBPLATMIG-1832][DNBPLATMIG-1202] Validation for aml_analyst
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
    Then I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    When I click on tab with label: "Alert Management"
    Then I see value: "userek test" in field: "pairRight fieldspan_WLM_assignedToName"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    And I see value: "aml analyst" in field: "pairRight fieldspan_WLM_assignedToName"
    When I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see value: "userek test" in field: "pairRight fieldspan_WLM_assignedToName"
    When I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see alert status: "Awaiting Information"
    When I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Awaiting Information"
    And I logout from application

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: [DNBPLATMIG-2166][DNBPLATMIG-1202] Validation for aml_controller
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
    When I run test for following jira stories: "DNBPLATMIG-2679"
    But I do not see tab with label: "BO Relationship"
    And I clear step specific jiras
    Then I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-2455"
    And I click on tab with label: "UID"
    Then I see any element with id: "DNB_WLM_AlertDetailsUID_listTable"
    When I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%WLM Batch%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    When I click on tab with label: "Alert Management"
    Then I see value: "WLM Batch" in field: "pairRight fieldspan_WLM_assignedToName"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    And I see value: "aml controller" in field: "pairRight fieldspan_WLM_assignedToName"
    When I click WLM Key Action button with label: "Assign"
    And I enter value: "%WLM Batch%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see value: "WLM Batch" in field: "pairRight fieldspan_WLM_assignedToName"
    When I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see alert status: "Awaiting Information"
    When I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Awaiting Information"
    When I click WLM Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I logout from application

  @DNBPLATMIG-2215
  @DNBPLATMIG-1878
  @DNBPLATMIG-2720
  Scenario: [DNBPLATMIG-2215][DNBPLATMIG-1878][DNBPLATMIG-2720] Validation WLM Alerts CDD/ODD tab
    When I log into application by login: "admin" and password: "password"
    And I click element with label: "WLM Alerts CDD/ODD"
    And I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "2" in section name: "WLM Alerts CDD/ODD"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I go to Home Page
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Alerts CDD/ODD"
    And I click on select check box in row: "2" in section name: "WLM Alerts CDD/ODD"
    And I click icon button with hint: "Assign To Me"
    And I click element by id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails_1110"
    Then I see alert status: "Under Investigation"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see alert status: "Under Investigation"
    When I run test for following jira stories: "DNBPLATMIG-2720"
    And I click button with label: "Audit"
    Then I see value: "Assign To Me (Mass Action)" in dropdown list with name: "DNB_ACTION_ALERT"
    When I clear step specific jiras
    And I logout from application
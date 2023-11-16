#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"

@all
@wlm_batch
@wlm
@P1
@WLMWorkflowAction
Feature: [WLM_BATCH][P1] WLM Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-1254
  @DNBPLATMIG-1832
  @DNBPLATMIG-1202
  @DNBPLATMIG-2448
  Scenario: [DNBPLATMIG-1254][DNBPLATMIG-1832][DNBPLATMIG-1202][DNBPLATMIG-2448] Check if assign to me/assign works correctly for WLM alerts (admin) - alert validation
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
  Scenario Outline: [DNBPLATMIG-1254][DNBPLATMIG-1832][DNBPLATMIG-1202][DNBPLATMIG-2448][DNBPLATMIG-1759] Check if assign to me/assign works correctly for WLM alerts (admin) - Assigning to <assignedToUser>
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign"
    And I fulfill Search EIM User page with user: "<assignedToUser>"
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
  Scenario: [DNBPLATMIG-1254][DNBPLATMIG-1832][DNBPLATMIG-1202][DNBPLATMIG-2448][DNBPLATMIG-1737][DNBPLATMIG-1922] Check if assign to me/assign works correctly for WLM alerts (admin) - Request For Information key action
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
  Scenario: [DNBPLATMIG-1254][DNBPLATMIG-1832][DNBPLATMIG-1202] Check if assign to me/assign works correctly for WLM alerts (aml_analyst)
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
  Scenario: [DNBPLATMIG-2166][DNBPLATMIG-1202] Check if assign to me/assign works correctly for WLM alerts (aml_controller)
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

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998] Check workflow actions - getting proper alert
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I add the "Check Reason" column to the result section on all alerts
    And I enter value: "PEP" to filter field: "Check Reason"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I am getting Alert ID from main content on Alert Details Page
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998] Check workflow actions - Assign To Me key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1202
    @DNBPLATMIG-2469
    @DNBPLATMIG-1832
    @DNBPLATMIG-2190
    @DNBPLATMIG-2998
  Scenario Outline: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998] Check workflow actions - Assign To <assignToUser> key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click WLM Key Action button with label: "Assign"
    And I enter value: "<assignToUser>" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

    Examples:
      | assignToUser          |
      | WLMbatch Investigator |

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998] Check workflow actions - Assign To Me key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998] Check workflow actions - Request For Information key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see alert status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998] Check workflow actions - Information Received key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I logout from application

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  @DNBPLATMIG-1916
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998][DNBPLATMIG-1916] Check workflow actions - Disprove key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Disprove"
    Then I see warning containing message: "Could not execute Disprove workflow action. All hits shoud be excluded as Not PEP/Not Self PEP/Not Sanctioned/More Information needed list."
    When I select value: "Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Same person" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 1" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click button with label: "Disprove"
    And I click button with label: "Save"
    And I click on tab with label: "Alert Management"
    Then I see alert status: "Disproved"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  @DNBPLATMIG-1916
  @DNBPLATMIG-2273
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998][DNBPLATMIG-1916][DNBPLATMIG-2273] Check workflow actions - Reopen key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    When I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "International PEP" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click element with label: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH RISK" in row: "1" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Update"
    And I logout from application

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  @DNBPLATMIG-1916
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998][DNBPLATMIG-1916] Check workflow actions - Match key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Match"
    Then I see checkbox with name: "PEP_FLAG" is selected
    And Field with name: "PEP_FLAG" is disabled
    And Field with name: "SANCTIONED_FLAG" is disabled
    When I click button with label: "Save"
    Then I see alert status: "Confirmed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1202
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2190
  @DNBPLATMIG-2998
  @DNBPLATMIG-1199
  Scenario: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998][DNBPLATMIG-1199] Check workflow actions - Reopen key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1847
    @DNBPLATMIG-1202
    @DNBPLATMIG-2154
    @DNBPLATMIG-2917
    @DNBPLATMIG-2899
  Scenario Outline: [AC S1][DNBPLATMIG-1847][DNBPLATMIG-1202][DNBPLATMIG-2154][DNBPLATMIG-2917][DNBPLATMIG-2899] Check if Link To New/Link to Existing case works correctly for WLM alerts - Error message
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "<tab>"
    Then I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    And I logout from application

    Examples:
      | tab                |
      | WLM Batch Alerts   |
      | WLM Alerts CDD/ODD |

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  @DNBPLATMIG-2154
  @DNBPLATMIG-2917
  @DNBPLATMIG-2899
  Scenario: [AC S1][DNBPLATMIG-1847][DNBPLATMIG-1202][DNBPLATMIG-2154][DNBPLATMIG-2917][DNBPLATMIG-2899] Check if Link To New/Link to Existing case works correctly for WLM alerts - Assign To Me key action
    When I log into application by login: "admin" and password: "password"
    When I click on tab with label: "WLM Alerts CDD/ODD"
    When I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    And I am getting Alert ID from main content on Alert Details Page
    Then I see alert status: "Under Investigation"
    And I logout from application

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  @DNBPLATMIG-2154
  @DNBPLATMIG-2917
  @DNBPLATMIG-2899
  @DNBPLATMIG-1985
    # Requirements changed by DNBPLATMIG-4880
  Scenario: [AC S1][DNBPLATMIG-1847][DNBPLATMIG-1202][DNBPLATMIG-2154][DNBPLATMIG-2917][DNBPLATMIG-2899][DNBPLATMIG-1985] Check if Link To New/Link to Existing case works correctly for WLM alerts - Link To New Case key action
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click WLM Key Action button with label: "Link To New Case"
    And I select value: "ØKOKRIM" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    When I click button with label: "Save"
    And I enter value: "test 1234" to text field: "CASE_NARRATIVE"
    And I run test for following jira stories: "DNBPLATMIG-1850"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.CASE.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see alert status: "Linked"
    And I logout from application

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  @DNBPLATMIG-2154
  @DNBPLATMIG-2917
  @DNBPLATMIG-2899
  Scenario: [AC S1][DNBPLATMIG-1847][DNBPLATMIG-1202][DNBPLATMIG-2154][DNBPLATMIG-2917][DNBPLATMIG-2899] Check if Link To New/Link to Existing case works correctly for WLM alerts - Unlink key action
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I logout from application

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  @DNBPLATMIG-2154
  @DNBPLATMIG-2917
  @DNBPLATMIG-2899
  Scenario: [AC S1][DNBPLATMIG-1847][DNBPLATMIG-1202][DNBPLATMIG-2154][DNBPLATMIG-2917][DNBPLATMIG-2899] Check if Link To New/Link to Existing case works correctly for WLM alerts - Link To Existing Case key action
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see alert status: "Linked"
    And I logout from application

  @DNBPLATMIG-1257
  @DNBPLATMIG-2690
  @DNBPLATMIG-2828
  @DNBPLATMIG-2733
  @DNBPLATMIG-2410
  Scenario: [DNBPLATMIG-1257][DNBPLATMIG-2690][DNBPLATMIG-2828][DNBPLATMIG-2733][DNBPLATMIG-2410] Check Mass close WLM Action on Homepage
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "WLM - Batch Mass Action"
    And I run test for following jira stories: "DNBPLATMIG-1922"
    And I select value: "Mass Close" from dropdown list with name: "ACTION_CODE" in popup section
    Then I see value: "Closed Without Investigation" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Duplicate Alert" in dropdown list with name: "REASON_CODE"
    When I click button with label: "Save" in popup section
    And I clear step specific jiras
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I run test for following jira stories: "DNBPLATMIG-1814"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I clear step specific jiras
    Then I see alert status: "Closed"
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Assign To Me key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select value: "ALERT_IDENTIFIER" from "ALERT_HEADER" where "CHECK_NAME NOT LIKE '%Self_Declared_PEP_Bank%' AND ALERT_TEXT NOT LIKE '%SANCTION%' AND ALERT_TEXT NOT LIKE '%Self PEP%' AND SOURCE_SYSTEM = 'WLM BATCH' AND ROWNUM = 1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I am getting Alert ID from main content on Alert Details Page
    And I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1331
    @DNBPLATMIG-2469
    @DNBPLATMIG-1832
    @DNBPLATMIG-2998
  Scenario Outline: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Assign key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click WLM Key Action button with label: "Assign"
    And I fulfill Search EIM User page with user: "<assignedToUser>"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

    Examples:
      | assignedToUser        |
      | WLMbatch Investigator |

  @DNBPLATMIG-1331
    @DNBPLATMIG-2469
    @DNBPLATMIG-1832
    @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Request For Information key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    When I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see alert status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1331
    @DNBPLATMIG-2469
    @DNBPLATMIG-1832
    @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Information Received key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.NOT_ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
    @DNBPLATMIG-1916
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998][DNBPLATMIG-1916]- WLM PEP & Sanctions alerts - workflow changes - Disprove key Action (without PEP fulfilling)
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Disprove"
    Then I see warning containing message: "Could not execute Disprove workflow action. All hits shoud be excluded as Not PEP/Not Self PEP/Not Sanctioned/More Information needed list."
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Disprove key Action (with PEP fulfilling)
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Not PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Same person" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 1" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click button with label: "Disprove"
    And I click button with label: "Save"
    Then I see alert status: "Disproved"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.DISPROVED.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Reopen key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
    @DNBPLATMIG-2273
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998][DNBPLATMIG-2273] WLM PEP & Sanctions alerts - workflow changes - Match key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select value: "ALERT_IDENTIFIER" from "ALERT_HEADER" where "ALERT_TEXT LIKE '%SANCTION%' AND SOURCE_SYSTEM = 'WLM BATCH' AND ROWNUM = 1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I am getting Alert ID from main content on Alert Details Page
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "Sanction Matches"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "Complete sanction" from dropdown list with name: "CATEGORY"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    Then I see alert status: "Confirmed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.CONFIRMED.ACTIONS"

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Reopen key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1922
  Scenario: [DNBPLATMIG-1922] Updated reason codes for WLM alerts
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "AT_2_BATCH_000004"
    And I click element with label: "Alerts"
    And I enter value: "WLM - Sanctions & PEP" to filter field: "Type/Sub-Type"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Close"
    Then I see value: "Closed Without Investigation" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Duplicate Alert" in dropdown list with name: "REASON_CODE"
    When I click button with label: "Cancel"
    And I run test for following jira stories: "DNBPLATMIG-2431"
    And I select value: "Confirmed Sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-2699"
    But I do not see any element with label: "PEP Risk Relationship Evaluation"
    When I clear step specific jiras
    And I click WLM Key Action button with label: "Match"
    Then I see value: "Match found" in dropdown list with name: "REASON_CODE"
    And I see value: "Other" in dropdown list with name: "REASON_CODE"
    When I click button with label: "Cancel"
    And I select value: "Not sanctioned list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I click WLM Key Action button with label: "Disprove"
    Then I see value: "More information needed" in dropdown list with name: "REASON_CODE"
    And I see value: "Not the same person/entity/vessel" in dropdown list with name: "REASON_CODE"
    When I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-2617
  Scenario: [DNBPLATMIG-2617] WLM Case: Re open button should not appear twice for Closed WLM case
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "WLM - Sanctions & PEP", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I go to Case with id: "[CASE_NAME]"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I logout from application

  @DNBPLATMIG-2835
  Scenario: [DNBPLATMIG-2835] WLM Case: Related case tab, user is directed to the case detail screen
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "WLM - Sanctions & PEP", organizationUnit: "Norway LC"
    And I store value in field: "CASE_NAME" under variable with name: "firstCaseName"
    And I create new Case with narrativeCase: "test2", type: "WLM - Sanctions & PEP", organizationUnit: "Norway LC"
    And I store value in field: "CASE_NAME" under variable with name: "secondCaseName"
    And I select menu option: "Group Work->All Cases" to call screen
    And I go to Case with id: "[firstCaseName]"
    And I click on tab with part of label: "Related Cases"
    And I click icon button with hint: "Link another case to this case"
    And I enter value: "[secondCaseName]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click on link in row: "1" in field "ASSOC_CASE_NAME" in section name: "Related Cases (1)"
    Then I do not see value: "[firstCaseName]" in field: "pairRight fieldspan_AML__CaseName_Edit"
    But I see value: "[firstCaseName]" in field: "CASE_NAME" in row: "1" in section name: "Related Cases (1)"
    When I click on link in row: "1" in field "ASSOC_CASE_NAME" in section name: "Related Cases (1)"
    Then I see value: "[firstCaseName]" in field: "pairRight fieldspan_AML__CaseName_Edit"
    And I logout from application

  @DNBPLATMIG-1847
  @DNBPLATMIG-1202
  Scenario: [DNBPLATMIG-1847][DNBPLATMIG-1202] Check if Link To New/Link to Existing case works correctly for WLM alerts (aml norwegian)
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
    And I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    When I click WLM Key Action button with label: "Link To New Case"
    And I click button with label: "Save"
    And I enter value: "test 1234" to text field: "CASE_NARRATIVE"
    And I run test for following jira stories: "DNBPLATMIG-1850"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    Then I see value: "WLM - Sanctions & PEP" in field: "pairRight fieldspan_AML__TypeSubType"
    When I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-1985"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.CASE.ALTINN_STATUS.UNDER_INVESTIGATION.ACTIONS"
    When I clear step specific jiras
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see alert status: "Linked"
    When I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I run test for following jira stories: "DNBPLATMIG-2227"
    Then I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Doubt Present        | REASON_CODE         |
      | Regrouping of Alerts | REASON_CODE         |
    When I click button with label: "Save"
    And I clear step specific jiras
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I see value: "[ALERT_IDENTIFIER]" in field: "ALERT_IDENTIFIER" in row: "1" in section: "Current Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see alert status: "Linked"
    When I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I logout from application

  @DNBPLATMIG-2820
  Scenario: [DNBPLATMIG-2820] Case linking when selected the Link to Existing case key action on a WLM alert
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
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    And I see section with name: "Case Details"
    And I logout from application

  @DNBPLATMIG-2167
  Scenario: [DNBPLATMIG-2167] Check comments in Audit Logs for WLM Batch alert
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click on tab with label: "Audit Logs"
    And I click WLM Key Action button with label: "Assign To Me"
    Then I see value: "Assign To Me" in field: "cell_WLM_actionDescription_New_47" in row: "1" in section name: "Audit Logs"
    When I click WLM Key Action button with label: "Assign"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see value: "Assign" in field: "cell_WLM_actionDescription_New_47" in row: "1" in section name: "Audit Logs"
    And I logout from application

  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-2998] Missing Closed on date for WLM alerts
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
    Then I see alert status: "Closed"
    When I store value in field: "CLOSED_ON"
    Then I see value: "[CLOSED_ON]" in field: "pairRight fieldspan_WLM_Alert_Closed_On"
    When I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I logout from application

  @DNBPLATMIG-2856
  Scenario: [DNBPLATMIG-2856] I check Mass Close for WLM Batch Alerts (All Alerts)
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
    Then I see success containing message: "Workflow action completed."
    When I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    Then I see value: "Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-2819
  Scenario Outline: [DNBPLATMIG-2819] Test for blank option available under Case reason dropdown - creating case to link
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new Case with narrativeCase: "DNBPLATMIG-2819", type: "<type>", organizationUnit: "Norway Eiendom"
    And I logout from application

    Examples:
      | type                      |
      | AML - Suspicious Activity |

  @DNBPLATMIG-2819
  Scenario Outline: [DNBPLATMIG-2819] Test for blank option available under Case reason dropdown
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
    And I select value: "<type>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    Then I see screen ID: "DNB_WLM__SelectReasonCommentFlags"
    When I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    And I logout from application

    Examples:
      | type                      |
      | AML - Suspicious Activity |
      | WLM - Sanctions & PEP     |

  @DNBPLATMIG-2215
  @DNBPLATMIG-1878
  @DNBPLATMIG-2720
  Scenario: [DNBPLATMIG-2215][DNBPLATMIG-1878][DNBPLATMIG-2720] Check if assign to me mass action works correctly for WLM alerts (admin)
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
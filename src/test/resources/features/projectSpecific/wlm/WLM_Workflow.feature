@all
@wlm_batch
@wlm
@P1
@WLMWorkflowAction2
Feature: [WLM_BATCH][P1][DNBPLATMIG-2166][DNBPLATMIG-1202] WLM Batch Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: Check status and key actions for WLM Batch Workflow
    When I log into application by login: "admin" and password: "password"
    And I select value: "ALERT_IDENTIFIER" from "ALERT_HEADER A JOIN WORKFLOW_WORKITEM W ON A.ALERT_KEY = W.ENTITY_KEY" where "A.FIRST_REASON = 'PEP' AND A.ALERT_TEXT LIKE '%Self PEP%' AND A.ALERT_TEXT NOT LIKE '%SANCTION%' AND W.STATUS_ID='1011' AND ROWNUM = 1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    Then I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-2614"
    Then I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsPEPDesc"
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSELFPEPDesc"
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSanctionedDesc"
    When I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    But I do not see value: "Connected Party" in field: "CUSTOMER_CATEGORY"
    When I run test for following jira stories: "DNBPLATMIG-2699"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I click on tab with part of label: "SELF PEP Matches"
    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I click element with label: "PEP Risk Relationship Evaluation"
    And I run PEP Risk Relationship Evaluation with data: rows: "1" - "2", PEP Risk: "HIGH RISK" and Comment
    And I clear step specific jiras
    And I click WLM Key Action button with label: "Match"
    #    And I click on checkbox with name: "SANCTIONED_FLAG"
    And I click button with label: "Save"
#    And I click button with label: "Accept"
    When I run test for following jira stories: "DNBPLATMIG-2653"
    Then I see alert status: "Confirmed"
    And I see value: "Yes" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsPEPDesc  platformRedBackground"
    And I see value: "Yes" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSELFPEPDesc  platformRedBackground"
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSanctionedDesc"
    And I see value: "National PEP" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsPEPTypeDesc"
    And I see value: "International PEP" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSELFPEPTypeDesc"
    When I clear step specific jiras
    And I logout from application

  @DNBPLATMIG-1202
    @DNBPLATMIG-2469
    @DNBPLATMIG-1832
    @DNBPLATMIG-2190
    @DNBPLATMIG-2998
  Scenario Outline: [AC S1][DNBPLATMIG-1202][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2190][DNBPLATMIG-2998] Check workflow actions - getting proper alert
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select value: "ALERT_IDENTIFIER" from "ALERT_HEADER A JOIN WORKFLOW_WORKITEM W ON A.ALERT_KEY = W.ENTITY_KEY" where "<whereCondition>"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I am getting Alert ID from main content on Alert Details Page
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.STATUS.NEW.ACTIONS"
    And I logout from application

    Examples:
      | whereCondition                                                                                                                             |
      | A.FIRST_REASON = 'PEP' AND A.ALERT_TEXT NOT LIKE '%Self PEP%' AND A.ALERT_TEXT NOT LIKE '%SANCTION%' AND W.STATUS_ID='1011' AND ROWNUM = 1 |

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
    And I see html attribute: disabledButton in radio button with name: "PEP_FLAG"
    And I see html attribute: disabledButton in radio button with name: "SANCTIONED_FLAG"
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

  @DNBPLATMIG-1922
  Scenario: [DNBPLATMIG-1922] Validation of reasons for WLM - Batch Mass Action
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "WLM - Batch Mass Action"
    And I select value: "Mass Close" from dropdown list with name: "ACTION_CODE" in popup section
    Then I see value: "Closed Without Investigation" in dropdown list with name: "REASON_CODE"
    And I see value: "Erroneous Alert" in dropdown list with name: "REASON_CODE"
    And I see value: "Duplicate Alert" in dropdown list with name: "REASON_CODE"
    When I click button with label: "Cancel" in popup section
    And I logout from application

  @DNBPLATMIG-1257
  @DNBPLATMIG-2690
  @DNBPLATMIG-2828
  @DNBPLATMIG-2733
  @DNBPLATMIG-2410
  Scenario: Preparing Alert to the next scenario: New -> Under Investigation
    # There is lack of alerts with Under Investigation status and plenty of alerts with status New. 
    # This ones with Under Investigation status are 'corrupted' and they can't be used for the below
    # scenario
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"

  @DNBPLATMIG-1257
  @DNBPLATMIG-2690
  @DNBPLATMIG-2828
  @DNBPLATMIG-2733
  @DNBPLATMIG-2410
    # Not closed when excluded alert
  Scenario: [DNBPLATMIG-1257][DNBPLATMIG-2690][DNBPLATMIG-2828][DNBPLATMIG-2733][DNBPLATMIG-2410] Check Mass close WLM Action on Homepage
    # There is lack of alerts with Under Investigation status and plenty of alerts with status New. 
    # This ones with Under Investigation status are 'corrupted' and they can't be used for the below
    # scenario
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    When I go to Home Page
    And I click on tab with label: "WLM Batch Alerts"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "WLM Batch Alerts"
    And I click icon button with hint: "WLM - Batch Mass Action"
    And I select value: "Mass Close" from dropdown list with name: "ACTION_CODE" in popup section
    And I click button with label: "Save" in popup section
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I run test for following jira stories: "DNBPLATMIG-1814"
    And I clear step specific jiras
    Then I see alert status: "Closed"
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Assign To Me key action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select value: "ALERT_IDENTIFIER" from "ALERT_HEADER A JOIN WORKFLOW_WORKITEM W ON A.ALERT_KEY = W.ENTITY_KEY_NUM" where "A.CHECK_NAME NOT LIKE '%Self_Declared_PEP_Bank%' AND A.ALERT_TEXT NOT LIKE '%SANCTION%' AND A.ALERT_TEXT NOT LIKE '%Self PEP%' AND A.SOURCE_SYSTEM = 'WLM BATCH' AND W.STATUS_ID='1011' AND ROWNUM = 1"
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
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Unlocking entities for wlm_batch
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-1331
    @DNBPLATMIG-2469
    @DNBPLATMIG-1832
    @DNBPLATMIG-2998
  Scenario Outline: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Assign key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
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
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Unlocking entities for wlm_batch
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Request For Information key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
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
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Unlocking entities for wlm_batch
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Information Received key Action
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
    And I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.USER.STATUS.ASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Unlocking entities for wlm_batch
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  @DNBPLATMIG-1916
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998][DNBPLATMIG-1916]- WLM PEP & Sanctions alerts - workflow changes - Disprove key Action (without PEP fulfilling)
    When I log into application by login: "wlm_batch" and password: "Password1"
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
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Unlocking entities for wlm_batch
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Disprove key Action (with PEP fulfilling)
    When I log into application by login: "wlm_batch" and password: "Password1"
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
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Unlocking entities for wlm_batch
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Reopen key Action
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

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  @DNBPLATMIG-2273
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998][DNBPLATMIG-2273] WLM PEP & Sanctions alerts - workflow changes - Match key Action
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I add the "Detection Check" column to the result section on all alerts
    And I add the "Check Reason" column to the result section on all alerts
    And I enter value: "SANCTIONS" to filter field: "Detection Check"
    And I enter value: "SANCTIONS" to filter field: "Check Reason"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alert"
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
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Unlocking entities for wlm_batch
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-1331
  @DNBPLATMIG-2469
  @DNBPLATMIG-1832
  @DNBPLATMIG-2998
  Scenario: [AC S1][DNBPLATMIG-1331][DNBPLATMIG-2469][DNBPLATMIG-1832][DNBPLATMIG-2998] WLM PEP & Sanctions alerts - workflow changes - Reopen key Action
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
    And I select View with name: "Generic"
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




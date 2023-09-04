@all
@common
@P1
@Case_Workflows
Feature: [AML][P1] All modules - Case workflows

  Background:
    Given I open environment

  @DNBPLATMIG-1651
  Scenario: [DNBPLATMIG-1651] WLM - Case workflows
    When I log into application by login: "wlm_case" and password: "Password1"
    And I create new Case with narrativeCase: "WLM Case", type: "WLM - Sanctions & PEP", organizationUnit: "Norway Eiendom"
    And I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Close"
    And I run test for following jira stories: "DNBPLATMIG-2222"
    And I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Not suspicious      | REASON_CODE         |
      | Other               | REASON_CODE         |
      | Previously reported | REASON_CODE         |
    And I clear step specific jiras
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I click Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: [DNBPLATMIG-1651] CDD - Case workflows
    When I log into application by login: "admin" and password: "password"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "CDD Test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-2619"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I see any element with id: "AML_CaseDetails_v32DNB_AML_CaseSummary_EditReportingInfo30_spanicon"
    And I see any element with id: "DNB_AML_CaseDetails_ReportedBy_Line"
    And I see any element with id: "AML__CaseDetails_CaseManagement_RO_v32"
    And I clear step specific jiras
    Then I logout from application
    When I log into application by login: "test_nor_cddcase" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_NOTASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Assign To Me"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I click Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: [DNBPLATMIG-1651] ODD - Case workflows
    When I log into application by login: "wlm_case" and password: "Password1"
    And I create new Case with narrativeCase: "ODD Case", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
    And I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I click Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: [DNBPLATMIG-1651] Alerts - Case workflows
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I run test for following jira stories: "DNBPLATMIG-1577"
    Then I see column: "CDD Risk" in section: "Matching Alerts"
    When I clear step specific jiras
    And I hove over element with title: "Create New Case"
    And I click on link with text: "AML - Suspicious Activity"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Update Case Details"
    And I click AML Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see case status: "Awaiting Information"
    When I click AML Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    When I run test for following jira stories: "DNBPLATMIG-2974"
    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
    And I create Altinn Report with caseReasons: "FN-lister (eller tilsvarende lister)"
    And I click AML Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    Then I see case status: "Pending Approval Altinn"
    When I go to Altinn Form
    Then I see value: "FN-lister (eller andre tilsvarende lister) " in Altinn Form
    When I clear step specific jiras
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: [DNBPLATMIG-1651] Toolbar button - Create Case by toolbar button
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
#    Create AML - Suspicious Activity Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "AML - Suspicious Activity"
    Then I do not see value: "New Case" in field: "CASE_NAME"
    And I see value: "AML - Suspicious Activity" in dropdown list with name: "DOMAIN_ID"
    When I click button with label: "Cancel"
#    Create Transaction Filtering Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "WLM - Transaction Filtering"
    Then I do not see value: "New Case" in field: "CASE_NAME"
    And I see value: "WLM - Filtering Transactions" in field: "DOMAIN_ID"
    When I click button with label: "Cancel"
#    Create WLM Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "WLM"
    Then I do not see value: "New Case" in field: "CASE_NAME"
    And I see value: "WLM" in field: "DOMAIN_ID"
    And I logout from application


  @DNBPLATMIG-2102
  Scenario: [DNBPLATMIG-2102] Toolbar on investigator home page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I hove over icon element with id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_1684_button_120_dd_icon"
    And I click on link with text: "AML - Manual"
    And I do not see value: "New Case" in field: "CASE_NAME"
    Then I logout from application

  @DNBPLATMIG-3091
  Scenario Outline: [AC S1][DNBPLATMIG-3091] Reason codes for «Close Case» are not as requested for all phase 3 alerts
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "<customer>"
    And I create Altinn Report with caseReasons: "Annet"
    And I click Key Action button with label: "Close"
    And I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Not suspicious      | REASON_CODE         |
      | Other               | REASON_CODE         |
      | Previously reported | REASON_CODE         |
    And I clear step specific jiras
    And I click button with label: "Save"
    And I see case status: "Closed"
    Then I logout from application

    Examples:
      | domain                       | customer          |
      | AML                          | JEREMY CLARCSON   |
      | AML - Suspicious Activity    | CYRIL ALLEN CYRIL |
      | AML - Manual                 | PAUL RUDD         |
      | AML - External               | HENRY CAVILL      |
      | AML - External Employee      | IRIS SHORT        |
      | CDD - Customer Acceptance    | JEREMY CLARCSON   |
      | CDD - Employee               | CYRIL ALLEN CYRIL |
      | ODD - Employee               | PAUL RUDD         |
      | CDD - ODD                    | HENRY CAVILL      |
      | WLM - Employee               | IRIS SHORT        |
      | WLM - Sanctions & PEP        | JEREMY CLARCSON   |
      | WLM - Filtering Transactions | CYRIL ALLEN CYRIL |
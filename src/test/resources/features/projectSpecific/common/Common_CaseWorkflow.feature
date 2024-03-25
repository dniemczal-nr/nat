@all
@common
@P1
@Case_Workflows
Feature: [AML][P1] Common - Case workflow

  Background:
    Given I open environment

    # covers DNBPLATMIG-2617
  @DNBPLATMIG-1651
  Scenario Outline: [DNBPLATMIG-1651] WLM - Case workflows
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I create new Case with narrativeCase: "WLM Case", type: "WLM - Sanctions & PEP", organizationUnit: "Norway Eiendom"
    Then I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    When I click Key Action button with label: "Close"
    And I run test for following jira stories: "DNBPLATMIG-2222"
    Then I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Not suspicious      | REASON_CODE         |
      | Other               | REASON_CODE         |
      | Previously reported | REASON_CODE         |
    When I clear step specific jiras
    And I click button with label: "Save"
    Then I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    When I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    When I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    When I click Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    When I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    Then I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I logout from application

    Examples:
      | user     |
      | wlm_case |

  @DNBPLATMIG-1651
  Scenario: [DNBPLATMIG-1651] CDD - Case workflows - admin actions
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
    Then I see case status: "Closed"
    When I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    Then I see any element with id: "AML_CaseDetails_v32DNB_AML_CaseSummary_EditReportingInfo30_spanicon"
    And I see any element with id: "DNB_AML_CaseDetails_ReportedBy_Line"
    And I see any element with id: "AML__CaseDetails_CaseManagement_RO_v32"
    And I logout from application

  @DNBPLATMIG-1651
  Scenario Outline: [DNBPLATMIG-1651] CDD - Case workflows - test_nor_cddcase actions
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_NOTASSIGNED_UNDER_INVESTIGATION.ACTIONS"
    When I click Key Action button with label: "Assign To Me"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    When I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    When I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    When I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    When I click Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    When I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    Then I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I logout from application

    Examples:
      | user             |
      | test_nor_cddcase |

  @DNBPLATMIG-1651
  Scenario Outline: [DNBPLATMIG-1651] ODD - Case workflows
    When I log into application by login: "<user>" and password: "Password1"
    And I create new Case with narrativeCase: "ODD Case", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
    Then I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    When I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    When I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    When I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    When I click Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    When I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    Then I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I logout from application

    Examples:
      | user     |
      | wlm_case |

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
  Scenario Outline: [DNBPLATMIG-1651] Toolbar button - Create <value> Case by toolbar button
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click arrow icon button with hint: "Create New Case" and choose text link: "<textLink>"
    Then I see value: "New Case" in field: "pairRight fieldspan_DNB_AML__CaseName_Edit"
    And I assert that value: "<caseValue>" is selected in dropdown list with name: "DOMAIN_ID"
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | textLink                    | caseValue                    |
      | AML - Suspicious Activity   | AML - Suspicious Activity    |
      | WLM - Transaction Filtering | WLM - Filtering Transactions |
      | WLM                         | WLM                          |


  @DNBPLATMIG-2102
  Scenario Outline: [DNBPLATMIG-2102] Toolbar on investigator home page
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I hove over icon element with id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_1684_button_120_dd_icon"
    And I click on link with text: "AML - Manual"
    Then I do not see value: "New Case" in field: "CASE_NAME"
    And I logout from application

    Examples:
      | user                           |
      | dnb_norwegian_aml_investigator |

  @DNBPLATMIG-3091
  Scenario Outline: [AC S1][DNBPLATMIG-3091] Reason codes for «Close Case» are not as requested for all phase 3 alerts
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "<customer>"
    And I create Altinn Report with caseReasons: "Annet"
    And I click Key Action button with label: "Close"
    Then I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Not suspicious      | REASON_CODE         |
      | Other               | REASON_CODE         |
      | Previously reported | REASON_CODE         |
    When I click button with label: "Save"
    Then I see case status: "Closed"
    And I logout from application

    Examples:
      | domain                       | customer                    |
      | AML                          | NICHOLAS GOCHE TASUNUNGURWA |
      | AML - Suspicious Activity    | CYRIL ALLEN CYRIL           |
      | AML - Manual                 | PAUL RUDD                   |
      | AML - External               | HENRY CAVILL                |
      | AML - External Employee      | IRIS SHORT                  |
      | CDD - Customer Acceptance    | NICHOLAS GOCHE TASUNUNGURWA |
      | CDD - Employee               | CYRIL ALLEN CYRIL           |
      | ODD - Employee               | PAUL RUDD                   |
      | CDD - ODD                    | HENRY CAVILL                |
      | WLM - Employee               | IRIS SHORT                  |
      | WLM - Sanctions & PEP        | NICHOLAS GOCHE TASUNUNGURWA |
      | WLM - Filtering Transactions | CYRIL ALLEN CYRIL           |
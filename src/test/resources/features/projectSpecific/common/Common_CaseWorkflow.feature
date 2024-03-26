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

  # DNBPLATMIG-3091 covered in DNBES-24 and DNBPLATMIG-2989
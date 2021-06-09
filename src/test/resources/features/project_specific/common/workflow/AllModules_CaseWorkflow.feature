@ignore
@REVIEW_ME

@common
@P1
@Case_Workflows
Feature: [AML][P1] All modules - Case workflows

  Background:
    Given I open environment

  @DNBPLATMIG-1651
  Scenario: WLM - Case workflows
    When I log into application by login: "wlm_case" and password: "Password1"
    And I create new AML Case with narrativeCase: "WLM Case", type: "Sanctions & PEP", organizationUnit: "Norway Eiendom"
    And I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click button with label: "Request For Information"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I click Key Action button with label: "Information Received"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: CDD - Case workflows
    When I log into application by login: "admin" and password: "password"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New CDD Case"
    And I enter value: "CDD Test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "DOMAIN_CODE"
    And I click button with label: "Save"
    Then I logout from application
    When I log into application by login: "test_nor_cddcase" and password: "Password1"
    And I see menu option: "Group Work->All Cases"
    And I click button with label: "Clear"
    And I select current date to
    And I click section with label: "Supplementary Attributes"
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
    And I click button with label: "Request For Information"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I click Key Action button with label: "Information Received"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: ODD - Case workflows
    When I log into application by login: "wlm_case" and password: "Password1"
    And I create new AML Case with narrativeCase: "ODD Case", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
    And I see that active workflow item has following status: "Under Investigation"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see case status: "Closed"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.CLOSED.ACTIONS"
    And I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click button with label: "Request For Information"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.ASSIGNED_AWAITING_INFORMATION.ACTIONS"
    And I click Key Action button with label: "Information Received"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: Alerts - Case workflows
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    When I run test for following jira stories: "DNBPLATMIG-1577"
    And I see column: "CDD Risk" in section: "Matching Alerts"
    And I clear step specific jiras
    And I hove over element with title: "Create New Case"
    And I click on link with text: "CDD - ODD"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I click Key Action button with label: "Information Received"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: toolbar button - Create Case by toolbar button
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
#    Create CDD - ODD Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "CDD - ODD"
    And I see value: "New Case" in field: "CASE_NAME"
    And I see value: "CDD - ODD" in field: "DOMAIN_CODE"
#    Create Transaction Filtering Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "Transaction Filtering"
    And I see value: "New Case" in field: "CASE_NAME"
    And I see value: "Filtering Transactions" in field: "DOMAIN_CODE"
#    Create WLM Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "WLM"
    And I see value: "New Case" in field: "CASE_NAME"
    And I see value: "WLM" in field: "DOMAIN_CODE"
    Then I logout from application

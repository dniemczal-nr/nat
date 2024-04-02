@all
@smoke
@P1
@AML_Case_Workflows

Feature: [AML][P1][DNBPLATMIG-2218] AML Case Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-2218
  Scenario: AML case: Close button should not be missing for Under Investigation AML case
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new Case with narrativeCase: "Test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application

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
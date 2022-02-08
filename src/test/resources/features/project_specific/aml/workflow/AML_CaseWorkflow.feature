@all
@common
@P1
@AML_Case_Workflows
Feature: [AML][P1] AML Case Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-2218
  Scenario: AML case: Close button should not be missing for Under Investigation AML case
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new Case from Home Page by toolbar button with caseNarrative: "Test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page

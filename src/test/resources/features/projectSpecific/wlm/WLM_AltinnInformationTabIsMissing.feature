@all
@wlm
@P1
@WriteAccessAlertPermissionWLM
Feature: [BASE][P1][DNBPLATMIG-2358] WLM - WLM case: Altinn information tab is missing in WLM case hence can’t see the reason for failed : submission failed

  Background:
    Given I open environment

  @DNBPLATMIG-2358
  Scenario: WLM case: Altinn information tab is missing in WLM case hence can’t see the reason for failed : submission failed
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I click icon button with hint: "Create New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway Markets" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
    Then I see section with name: "Activities"
    And I logout from application

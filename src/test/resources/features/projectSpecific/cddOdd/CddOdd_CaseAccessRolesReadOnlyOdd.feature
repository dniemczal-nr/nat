@all
@cdd_odd
@P1
@ODDCaseReadOnly
Feature: [BASE][P1] CDD ODD - Case Access Roles Read Only ODD

  Background:
    Given I open environment

  @DNBPLATMIG-2367
  @DNBPLATMIG-2011
  @DNBPLATMIG-3033
  Scenario: [AC S1][DNBPLATMIG-2367][DNBPLATMIG-2011][DNBPLATMIG-3033] ODD Case - Add Note, export to csv, Audit log
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I click icon button with hint: "Export to CSV"
    And I select tab: "Audit" in Assemble and View Case Information menu
    Then I see section with name: "Audit Log"
    When I select tab: "Add Note" in Assemble and View Case Information menu
    Then Button with label: "Save" is disabled
    When I click button with label: "Cancel" in popup section
    And I select Content tab in Assemble and View Case Information menu and go to: "Notes"
    And I click icon button with hint: "Add a New Note to the Case"
    Then Button with label: "Save" is disabled
    When I click button with label: "Cancel" in popup section
    And I click element with label: "Commentary"
    Then I do not see icon button with hint: "Add a New Note to the Case"
    And I logout from application

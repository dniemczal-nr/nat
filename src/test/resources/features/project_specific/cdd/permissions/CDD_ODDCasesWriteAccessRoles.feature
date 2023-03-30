@all
@common
@P1
@WriteAccessCasePermissionCDD_ODD
Feature: [BASE][P1] Write Access Case Permissions CDD and ODD

  Background:
    Given I open environment

  @DNBPLATMIG-2358
  Scenario: Norwegian groups: CDD Case Write Access
    When I log into application by login: "test_nor_cddcase" and password: "Password1"
    And I click icon button with hint: "Create New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Markets" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2358
  Scenario: Norwegian groups: ODD Case Write Access
    When I log into application by login: "test_nor_oddcase" and password: "Password1"
    And I click icon button with hint: "Create New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Markets" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
    And I logout from application
    Then I am on login page

@all
@cdd_odd
@P1
@WriteAccessCasePermissionCDD_ODD
Feature: [BASE][P1][DNBPLATMIG-2358] CDD ODD - Write Access Case Permissions CDD and ODD

  Background:
    Given I open environment

  @DNBPLATMIG-2358
  Scenario Outline: Norwegian groups: CDD and ODD Case Write Access
    When I log into application by login: "<user>" and password: "<password>"
    And I click icon button with hint: "Create New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Markets" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
    And I logout from application
    Then I am on login page

    Examples:
      | user             | password  |
      | test_nor_cddcase | Password1 |
      | test_nor_oddcase | Password1 |
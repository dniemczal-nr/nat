@all
@screen
@P3
@CreateCaseScreenCategory

Feature: [Case][P3] Screen Common - Want to be able to search for employees in DNB when filling out a name (would like suggestions of
  AB number candidates)

  #DNBPLATMIG-2917 overrides by DNBPLATMIG-4880

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I enter value: "test" to text field: "CASE_NARRATIVE"

  @DNBPLATMIG-1012
  Scenario: [AC S7][DNBPLATMIG-1012] Want to be able to search for employees in DNB when filling out a name (would like suggestions of
  AB number candidates)
    When I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Denmark PB" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I select value: "Elnaz Åge-WillyLystad, AB Number: BA86761" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    Then I see warning containing message: "You can only choose one employee from the list."
    And I logout from application
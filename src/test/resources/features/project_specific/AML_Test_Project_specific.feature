@all
@aml
@P2
@ignore
@SpecificProject
Feature: [AML][P2] Processing - Create Case - Test for DRAGON LITE

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario: Create Case by 1 step
    And I log into application by login: "admin" and password: "password"
#    And I create new Case with name: "Case_1234", description: "Test", type: "AML - Manual", Organization Unit: "Europe" and risk: "Low"
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I logout
    Then I am on login page

#  @DNBPLATMIG-34
#  Scenario: Create Case by few steps
#    And I log into application by login: "admin" and password: "password"
#    And I select menu option: "My Work->My Cases->Create Case" to call screen
#    And I enter value: "Case_1234" to text field: "CASE_NAME"
#    And I enter value: "Test" to text field: "CASE_DESCRIPTION"
#    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Europe" from dropdown list with name: "ORGANIZATION_UNIT"
#    And I click button with label: "Continue"
#    And I select value: "Low" from dropdown list with name: "CASE_RISK"
#    And I click button with label: "Save"
#    And I logout
#    Then I am on login page

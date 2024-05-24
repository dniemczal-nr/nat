@all
@cdd_odd
@P2
@CddOdd_DisableScoreContributions

Feature: [DNBPLATMIG-5799][CRR2024] Transaction contributions scaling method change

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5799
  Scenario: Validation if particular scenarios are off
    When I select menu option: "Scenario Manager - CDD->Scenario Manager" to call screen
    And I click on first configuration in production
    And I wait here for: "40" seconds
    And I click on tab with label: "Overview"
    Then I assert that scenario with name: "SC025 Business Location in EU-regulatory high risk country (Customer)" is "off" on Configuration Page
    And I assert that scenario with name: "SC301a Business Location in AML risk country (Customer)" is "off" on Configuration Page
    And I assert that scenario with name: "SC301b Business Location in Tax Haven country (Customer)" is "off" on Configuration Page
    And I logout from application

  @DNBPLATMIG-5799
  Scenario Outline: Rescore and check scenario visibility
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-5799"
    Then I wait and refresh after rescore, check value with name: "DNBPLATMIG-5799"
    And I do not see certain value: "SC025" in column name: "Check Name" in section: "Override (X)"
    When I click on tab with label: "Geography (X)"
    Then I do not see certain value: "SC301a" in column name: "Check Name" in section: "Geography "
    And I do not see certain value: "SC301b" in column name: "Check Name" in section: "Geography "

    Examples:
      | custID         |
      | DNBPLATMIG5799 |
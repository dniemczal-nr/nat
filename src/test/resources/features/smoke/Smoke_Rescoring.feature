@all
@smoke
@P2
@Smoke_Rescoring

Feature: Smoke - Rescoring

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @smoke_CustomerRescoring
  Scenario Outline: Customer rescoring
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<rescoreComment>"
    Then I wait and refresh after rescore, check value with name: "<rescoreComment>"
    And I logout from application

    Examples:
      | custID      | rescoreComment        |
      | 10001050000 | Smoke tests rescoring |
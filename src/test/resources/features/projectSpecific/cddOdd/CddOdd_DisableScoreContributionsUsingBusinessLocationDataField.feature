@all
@cdd_odd
@P2
@CddOdd_DisableScoreContributions

Feature: [CRR2024] Transaction contributions scaling method change

  @DNBPLATMIG-5799
  Scenario Outline: Open current Scenario Manager configuration
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Scenario Manager - CDD->Scenario Manager" to call screen
    And I click on first configuration in production
    #ToDo
    #Status validation of some scenarios On/Off
    Examples:
      | user  | password |
      | admin | password |

  @DNBPLATMIG-5799
  Scenario Outline: Rescore and check scenario visibility
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with id: "DNBPLATMIG5799"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-5799"
    Then I wait and refresh after rescore, check value with name: "DNBPLATMIG-5799"
    And I do not see certain value: "SC025" in column name: "Check Name" in section: "Override (X)"
    When I click on tab with label: "Geography (X)"
    Then I do not see certain value: "SC301a" in column name: "Check Name" in section: "Geography "
    And I do not see certain value: "SC301b" in column name: "Check Name" in section: "Geography "

    Examples:
      | user  | password |
      | admin | password |
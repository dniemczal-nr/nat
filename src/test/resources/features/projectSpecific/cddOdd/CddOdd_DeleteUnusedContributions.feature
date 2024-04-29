@all
@cdd_odd
@P2
@CddOdd_DeleteUnusedContributions

Feature: [DNBPLATMIG-5888][CRR2024] Delete unused contributions (S24)

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5888
  Scenario: Validation of invisibility of deleted scenarios
    When I select menu option: "Scenario Manager - CDD->Scenario Manager" to call screen
    And I click on first configuration in production
    And I wait here for: "40" seconds
    And I click on tab with label: "Detection"
    Then I do not see scenario: "SC307a Alerts generated on a AML risk country TM scenarios" on the list on configuration in production page
    And I do not see scenario: "SC307b Alerts generated on a Tax Haven risk country TM scenarios" on the list on configuration in production page
    And I do not see scenario: "SC302d Citizenship in regulatory high risk country Customer" on the list on configuration in production page
    And I do not see scenario: "SC401 Product Risk" on the list on configuration in production page
    And I do not see scenario: "SC402 Markets Product Risk" on the list on configuration in production page
    And I logout from application

    # steps with exporting process model and validation of logs in putty skipped

  @DNBPLATMIG-5888
  Scenario Outline: Validation of invisibility of deleted scenarios on customer CDD Risk Page
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    # Geography tab
    When I click element by id: "DNB_CRR_PillarGeoDetailstab"
    Then I do not see value: "SC302d" in field: "cell_CDD_ContributionCheckName_1"
    And I do not see value: "SC307a" in field: "cell_CDD_ContributionCheckName_1"
    And I do not see value: "SC401" in field: "cell_CDD_ContributionCheckName_1"
    And I do not see value: "SC402" in field: "cell_CDD_ContributionCheckName_1"
    And I logout from application
    Examples:
      | custID      | comment              |
      | 0101070000A | DNBPLATMIG-5888 Pers |
      | 14096453818 | DNBPLATMIG-5888 Corp |

  @DNBPLATMIG-5888
  Scenario: Validation of invisibility of deleted scenarios on CDD Customer Risk Contributions Page
    When I select menu option: "Dashboards->Customers dashboards->CDD Customer Risk Contributions" to call screen
    And I select value: "SC302d Citizenship in regulatory high risk country Customer" from tokenized list with name: "DNB_CDD_EIM__RiskContributionsSearch_tokenised_dropdown_DNB_CDD_CustRiskContribSearch_select_tokenised_chosen"
    And I select value: "SC307a Alerts generated on a AML risk country TM scenarios" from tokenized list with name: "DNB_CDD_EIM__RiskContributionsSearch_tokenised_dropdown_DNB_CDD_CustRiskContribSearch_select_tokenised_chosen"
    And I select value: "SC401 Product Risk" from tokenized list with name: "DNB_CDD_EIM__RiskContributionsSearch_tokenised_dropdown_DNB_CDD_CustRiskContribSearch_select_tokenised_chosen"
    And I select value: "SC402 Markets Product Risk" from tokenized list with name: "DNB_CDD_EIM__RiskContributionsSearch_tokenised_dropdown_DNB_CDD_CustRiskContribSearch_select_tokenised_chosen"
    And I logout from application
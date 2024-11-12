@all
@cdd_odd
@P2
@CDD_RevertSC032Contribution
Feature: [DNBPLATMIG-6173][CRR 2024] Revert SC032 contribution

  Background:
    Given I open environment

  @DNBPLATMIG-6173
  Scenario Outline: Customer Details -> CDD Risk tab check
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<customer_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<org_unit>" from dropdown list with id: "EIM_SearchCustomer__ORGUNIT_ID"
    And I click button with label: "Search"
    And I click on first link in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6173 Comment"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6173 Comment"
    Then I do not see value: "SC032 Transactions involving terror-financing countries" in field: "cell_CDD_ContributionCheckName_1"

    Examples:
      | login | password | customer_id | org_unit   |
      | admin | password | 123456789   | Denmark LC |

  @DNBPLATMIG-6173
  Scenario Outline: All Alerts screen check
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I do not see value: "SC032 Transactions involving terror-financing" in field: "CHECK_NAME"

    Examples:
      | login | password |
      | admin | password |

  @DNBPLATMIG-6173
  Scenario Outline: Dashboard screen check
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Dashboards->Alerts dashboards->CDD Alerts Risk Contributions" to call screen
    Then I do not see value: "SC032 Transactions involving terror-financing" in field: "CHECK_NAME"

    Examples:
      | login | password |
      | admin | password |
@all
@cdd_odd
@P3
@CddOdd_CDDRisk(AllOrgs)ScoreRounded
Feature: [EIM SCREENS] Score is not rounded to 2 decimal places on Alerts - All Orgs screen & CDD Risk (All Orgs) screen

  Background:
    Given I open environment

  @DNBPLATMIG-6071
  Scenario: Verification display on CDD Risk - All Orgs tab
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "123456789"
    And I click on tab with label: "CDD Risk - All Orgs"
    Then I see following values in table in section with following id
      | VALUE  | FIELD NAME     | ROW NUMBER | SECTION ID                 |
      | 457.59 | CUSTOMER_SCORE | 1          | DNB_CDD_Holistic_Cust_View |
      | 675.37 | CUSTOMER_SCORE | 2          | DNB_CDD_Holistic_Cust_View |
      | 457.59 | CUSTOMER_SCORE | 3          | DNB_CDD_Holistic_Cust_View |
      | 457.59 | CUSTOMER_SCORE | 4          | DNB_CDD_Holistic_Cust_View |
      | 448.86 | CUSTOMER_SCORE | 5          | DNB_CDD_Holistic_Cust_View |
      | 457.59 | CUSTOMER_SCORE | 6          | DNB_CDD_Holistic_Cust_View |
      | 457.59 | CUSTOMER_SCORE | 7          | DNB_CDD_Holistic_Cust_View |
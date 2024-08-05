@all
@cdd_odd
@P1
@cddOdd_Sc306_not_trigger_for_Retail
Feature: [DNBPLATMIG-6034][CRR 2024] 306a/b to not trigger for Retail ODD

  Background:
    Given I open environment

  @DNBPLATMIG-6034
  Scenario: Customer - corporate prospect
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I go to Customer with id: "12101050000"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6034 Test 1"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6034 Test 1"
    And I click on tab with part of label: "Geography"
    Then I see value: "SC306a Intention of transactions with AML risk country Customer" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "SC306b Intention of transactions with Tax Haven country Customer" in field: "cell_CDD_ContributionCheckName_1" in the table

  @DNBPLATMIG-6034
  Scenario: Customer - personal prospect
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I go to Customer with id: "11665554988"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6034 Test 2"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6034 Test 2"
    And I click on tab with part of label: "Geography"
    Then I see value: "SC306a Intention of transactions with AML risk country Customer" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "SC306b Intention of transactions with Tax Haven country Customer" in field: "cell_CDD_ContributionCheckName_1" in the table

  @DNBPLATMIG-6034
    Scenario: Database update
      When I run DB update: "update customers set DNB_CUSTOMER_PROSPECT ='C' where customer_id in ('PBNO12101050000','PBNO11665554988')"
    
  @DNBPLATMIG-6034
  Scenario: Customer - corporate customer
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I go to Customer with id: "12101050000"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6034 Test 3"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6034 Test 3"
    And I click on tab with part of label: "Geography"
    Then I see value: "SC306a Intention of transactions with AML risk country Customer" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "SC306b Intention of transactions with Tax Haven country Customer" in field: "cell_CDD_ContributionCheckName_1" in the table

  @DNBPLATMIG-6034
  Scenario: Customer - Personal customer
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I go to Customer with id: "11665554988"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6034 Test 4"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6034 Test 4"
    And I click on tab with part of label: "Geography"
    Then I do not see value: "SC306a Intention of transactions with AML risk country Customer" in field: "cell_CDD_ContributionCheckName_1"
#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@common
@P2
@CustomerSubjectScreen
Feature: [CDD][P2] Customer Subject Screen

  Background:
    Given I open environment

  @DNBPLATMIG-1563
  @DNBPLATMIG-2095
  Scenario: Be able to see the risk score for all the org. units a customer is present
    ## ---- CDD PART ----
    When I log into application by login: "admin" and password: "password"
    Then I go to Customer with name: "PAMELA ANDERSON"
    And I see value: "WLM Shanghai" in field: "ORGUNIT"
    And I click on tab with label: "CDD Risk - All Orgs"
    And I see value: "DNNO" in field: " ORG_UNIT"
    And I click on link in row: "1" in field "CUSTOMER_SOURCE_REF_ID" in section name: "Holistic Customer View for all Organization Units"
    And I see section with name: "Score Contributions"
    And I click on tab with label: "CDD Risk - All Orgs"
    And I see value: "DNCN" in field: " ORG_UNIT"
    And I click on tab with label: "Summary"
    And I see value: "WLM Norway" in field: "ORGUNIT"
    Then I logout from application

  @DNBPLATMIG-2452
  Scenario: Link type CO is displayed as CO in UI
    When I log into application by login: "admin" and password: "password"
    Then I go to Customer with id: "REF_SC005_CUDM333_05"
    And I click on tab with label: "Subjects"
    And I see value: "CO" in field: " LINKED_AS" in row: "1" in section: "Customers"
    Then I logout from application

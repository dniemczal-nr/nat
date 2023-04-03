#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@common
@P2
@CustomerSubjectScreen
Feature: [CDD][P2][DNBPLATMIG-1563][DNBPLATMIG-2095][DNBPLATMIG-3128] Customer Subject Screen

  Background:
    Given I open environment

  @DNBPLATMIG-1563
  @DNBPLATMIG-2095
    @DNBPLATMIG-3128
  Scenario: [AC S3] Be able to see the risk score for all the org. units a customer is present
    ## ---- CDD PART ----
    When I log into application by login: "admin" and password: "password"
    Then I go to Customer with name: "PAMELA ANDERSON"
    And I see value: "WLM Shanghai" in field: "ORGUNIT"
    And I click element with label: "CDD Risk - All Orgs"
    And I see value: "DNNO" in field: " ORG_UNIT"
    And I click on link in row: "1" in field "CUSTOMER_SOURCE_REF_ID" in section name: "Holistic Customer View for all Organization Units"
    When I run test for following jira stories: "DNBPLATMIG-3128"
    And I see value: "PAMELLA KARUZELLA ANDERSON" in field: "Cust_Name"
    And I click element with label: "CDD Risk - All Orgs"
    And I see value: "DNCN" in field: " ORG_UNIT"
    And I click element with label: "Summary"
    And I see value: "WLM Norway" in field: "ORGUNIT"
    Then I logout from application

#  @DNBPLATMIG-2452
#  Scenario: Link type CO is displayed as CO in UI
#    When I log into application by login: "admin" and password: "password"
#    Then I go to Customer with id: "223070973"
#    And I click element with label: "Subjects"
#    And I enter value: "CO" to filter field: "Related as"
#    And I see value: "CO" in field: "LINKED_AS" in row: "1" in section: "Customers"
#    Then I logout from application

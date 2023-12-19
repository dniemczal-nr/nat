#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@screen
@P2
@CustomerSubjectScreen
Feature: [CDD][P2][DNBPLATMIG-1563][DNBPLATMIG-2095][DNBPLATMIG-3128] Screen CDD ODD - Be able to see the risk score for all the org. units a customer is present

  Background:
    Given I open environment

  @DNBPLATMIG-1563
    @DNBPLATMIG-2095
    @DNBPLATMIG-3128
  Scenario Outline: [AC S3] Be able to see the risk score for all the org. units a customer is present
    ## ---- CDD PART ----
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with name: "<custName>"
    Then I see value: "WLM Shanghai" in field: "pairRight fieldspan_EIM_BioSummary_orgUnit"
    When I click on tab with label: "CDD Risk - All Orgs"
    Then I see value: "DNNO" in field: " ORG_UNIT" in the table
    When I click on link in row: "1" in field "CUSTOMER_SOURCE_REF_ID" in section name: "Holistic Customer View for all Organization Units"
    Then I see value: "<extendedCustName>" in field: "pairRight fieldspan_EIM_BioSummary_name"
    When I click on tab with part of label: "CDD Risk - All Orgs"
    Then I see value: "DNCN" in field: " ORG_UNIT" in the table
    When I click on tab with label: "Summary"
    Then I see value: "WLM Norway" in field: "pairRight fieldspan_EIM_BioSummary_orgUnit"
    And I logout from application
    Examples:
      | custName        | extendedCustName           |
      | PAMELA ANDERSON | PAMELLA KARUZELLA ANDERSON |

#  @DNBPLATMIG-2452
#  Scenario: Link type CO is displayed as CO in UI
#    When I log into application by login: "admin" and password: "password"
#    Then I go to Customer with id: "223070973"
#    And I click element with label: "Subjects"
#    And I enter value: "CO" to filter field: "Related as"
#    And I see value: "CO" in field: "LINKED_AS" in row: "1" in section: "Customers"
#    Then I logout from application

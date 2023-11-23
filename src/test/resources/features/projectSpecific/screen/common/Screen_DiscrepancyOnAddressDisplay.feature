@all
@screen
@P2
@COMMON_DiscrepancyOnAddressDisplay
Feature: [COMMON][P2][DNBPLATMIG-3193] Screen Common - Discrepancy on Address display in UI on 2 different screens

  Background:
    Given I open environment

  @DNBPLATMIG-3193
  Scenario Outline: [AC S12] Discrepancy on Address display in UI on 2 different screens
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with id: "<custID>"
    Then I see page with title: "EIM: Customer: <custName>"
    When I click on tab with part of label: "<tabName>"
    Then I see value: "<address>" in field: "pairRight fieldspan_EIM_BioSummary_Address"
    And I logout from application


    Examples:
      | user  | password | custName         | custID      | tabName              | address                                |
      # personal
      | admin | password | JOSE MARIA SISON | 19801050000 | Biographical Summary | Kolola Pushta Street, City, 555000, AF |
      # corp
      | admin | password | ROSA PRATT-HJE   | 300105000   | Company Overview     | 8731 RUSSIA LANE, City, 30066, CD      |
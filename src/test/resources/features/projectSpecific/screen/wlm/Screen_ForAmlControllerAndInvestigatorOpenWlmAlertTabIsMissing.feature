@all
@screen
@P2
@CustomerDetailsScreen
Feature: [BASE][P2][DNBPLATMIG-3008] Screen Common - For AML Controller and Investigator users, 'Open WLM Alert' tab is missing in Customers
  Screen in Alerts

  Background:
    Given I open environment

  @DNBPLATMIG-3008
  Scenario: [AC S1] Validating for AML user
    When I log into application by login: "aml_dnb" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    And I click element with label: "Open AML Alerts"
    Then I do not see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    When I click element with label: "Alerts - All Orgs"
    And I click element with label: "AML - All Orgs"
    And I click element with label: "Open AML Alerts"
    Then I do not see tab with label: "Open CDD/KYC Alerts"
    And I do not see tab with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario Outline: [AC S1] Validating for <user>
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    Then I do not see tab with label: "Open AML Alerts"
    When I click element with label: "Open CDD/KYC Alerts"
    Then I do not see tab with label: "Open WLM Alerts"
    When I click on tab with label: "Alerts - All Orgs"
    Then I do not see tab with label: "Open AML Alerts"
    When I click element with label: "Open CDD/KYC Alerts"
    And I click element with label: "<label>"
    Then I do not see tab with label: "Open WLM Alerts"
    And I logout from application

    Examples:
      | user    | password  | label          |
      | cdd_dnb | Password1 | CDD - All Orgs |
      | odd_dnb | Password1 | ODD - All Orgs |

  @DNBPLATMIG-3008
  Scenario: [AC S1][DNBPLATMIG-3008] Validating for WLM Batch user
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I go to Customer with name: "%A%"
    And I click on tab with label: "Alerts"
    And I click element with label: "All Alerts"
    Then I do not see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    When I click element with label: "Open WLM Alerts"
    And I click on tab with label: "Alerts - All Orgs"
    Then I do not see tab with label: "Open AML Alerts"
    And I do not see tab with label: "Open CDD/KYC Alerts"
    When I click element with label: "WLM - All Orgs"
    And I click element with label: "Open WLM Alerts"
    And I logout from application

  @DNBPLATMIG-3008
  Scenario: [AC S1] Validating for Case Read-Only user
    When I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I go to Customer with name: "%A%"
    Then I do not see tab with label: "Alerts"
    And I do not see tab with label: "Alerts - All Orgs"
    And I logout from application
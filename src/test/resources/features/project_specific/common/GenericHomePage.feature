@all
@common
@P2
@HomePageAllDomains
Feature: [BASE][P2] Permissions for Generic Home Page

  Background:
    Given I open environment
    Then I am on login page

  @DNBPLATMIG-2345
  @DNBPLATMIG-1987
  Scenario:  AML Home Page
    When I log into application by login: "aml_dnb" and password: "Password1"
    Then I see section with name: "AML Alerts"
    And I do not see button with label: "Switch to Generic Homepage"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2345
  Scenario:  CDD Home Page
    When I log into application by login: "cdd_dnb" and password: "Password1"
    Then I see section with name: "CDD Alerts"
    And I do not see button with label: "Switch to Generic Homepage"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2345
  Scenario:  ODD Home Page
    When I log into application by login: "odd_dnb" and password: "Password1"
    Then I click on tab with label: "ODD Alerts"
    Then I click on tab with label: "ODD SAR flagged"
    And I do not see button with label: "Switch to Generic Homepage"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2345
  Scenario:  WLM Batch Home Page
    When I log into application by login: "wlm_batch" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    Then I click on tab with label: "WLM Alerts CDD/ODD"
    Then I click on tab with label: "New Relationships To Evaluate"
    Then I click on tab with label: "Expired Relationships to Evaluate"
    And I do not see button with label: "Switch to Generic Homepage"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2345
  Scenario:  WLM Real Time Home Page
    When I log into application by login: "dnb_wlm_rt" and password: "Password1"
    Then I see section with name: "WLM Payments"
    And I do not see button with label: "Switch to Generic Homepage"
    And I logout from application
    Then I am on login page

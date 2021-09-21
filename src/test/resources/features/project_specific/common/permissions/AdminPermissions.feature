@all
@common
@P2
@AdminPermissions
Feature: [CDD][P2] Admin Permissions

  Background:
    Given I open environment

  @DNBPLATMIG-1308
  Scenario: Separate permission for changing risk - admin user should see Change Risk button
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I store value in field: " CUSTOMER_ID" in row: "1" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click on link with text: "[ CUSTOMER_ID]"
    And I click on tab with label: "CDD Risk"
    And I click button with label: "Change Risk"
    And I click button with label: "Cancel" in popup section
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1308
  Scenario: Separate permission for changing risk - dnb_norwegian_aml_investigator user should not see Change Risk button
    When I log into application by login: "dnb_ne_invest_control" and password: "Password1"
    And I store value in field: " CUSTOMER_ID" in row: "1" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click on link with text: "[ CUSTOMER_ID]"
    And I click on tab with label: "CDD Risk"
    And I do not see button with label: "Change Risk"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1308
  Scenario: Separate permission for changing risk - dnb_aml_uk_invest user should not see Change Risk button
    When I log into application by login: "dnb_aml_uk_invest" and password: "Password1"
    And I store value in field: " CUSTOMER_ID" in row: "1" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click on link with text: "[ CUSTOMER_ID]"
    And I click on tab with label: "CDD Risk"
    And I do not see button with label: "Change Risk"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1308
  Scenario: Separate permission for changing risk - dnb_norwegian_aml_investigator user should not see Change Risk button
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I store value in field: " CUSTOMER_ID" in row: "1" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click on link with text: "[ CUSTOMER_ID]"
    And I click on tab with label: "CDD Risk"
    And I do not see button with label: "Change Risk"
    And I logout from application
    Then I am on login page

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
    And I go to Customer with name: "PATRICK CHINAMASA"
    And I click on tab with label: "CDD Risk"
    And I click button with label: "Change Risk"
    And I click button with label: "Cancel" in popup section
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1308
  Scenario: Separate permission for changing risk - dnb_norwegian_aml_investigator user should not see Change Risk button
    When I log into application by login: "dnb_ne_invest_control" and password: "Password1"
    And I go to Customer with name: "PATRICK CHINAMASA"
    And I click on tab with label: "CDD Risk"
    And I do not see button with label: "Change Risk"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1308
  Scenario: Separate permission for changing risk - dnb_aml_uk_invest user should not see Change Risk button
    When I log into application by login: "dnb_aml_uk_invest" and password: "Password1"
    And I go to Customer with name: "SCARLETT JOHANSSON"
    And I click on tab with label: "CDD Risk"
    And I do not see button with label: "Change Risk"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1308
  Scenario: Separate permission for changing risk - dnb_norwegian_aml_investigator user should not see Change Risk button
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Customer with name: "PATRICK CHINAMASA"
    And I click on tab with label: "CDD Risk"
    And I do not see button with label: "Change Risk"
    And I logout from application
    Then I am on login page

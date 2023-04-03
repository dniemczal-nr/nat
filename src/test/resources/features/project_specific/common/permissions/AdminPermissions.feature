@all
@common
@P2
@AdminPermissions
Feature: [CDD][P2][DNBPLATMIG-1308] Admin Permissions - Separate permission for changing risk

  Background:
    Given I open environment

  @DNBPLATMIG-1308
  Scenario: Admin user should see Change Risk button
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I go to Customer with name: "PATRICK CHINAMASA"
    And I click on tab with label: "CDD Risk"
    And I click button with label: "Change Risk"
    And I click button with label: "Cancel" in popup section
    And I logout from application

  @DNBPLATMIG-1308
  Scenario Outline: <user> should not see Change Risk button
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with name: "<customer>"
    And I click on tab with label: "CDD Risk"
    And I do not see button with label: "Change Risk"
    And I logout from application

    Examples:
      | user                           | password  | customer           |
      | dnb_ne_invest_control          | Password1 | PATRICK CHINAMASA  |
      | dnb_aml_uk_invest              | Password1 | SCARLETT JOHANSSON |
      | dnb_norwegian_aml_investigator | Password1 | PATRICK CHINAMASA  |

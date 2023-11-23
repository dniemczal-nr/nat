@all
@cdd_odd
@P1
@Command_and_Control_Configurator
Feature: [CDD][P1][DNBPLATMIG-2369][DNBPLATMIG-2403][DNBPLATMIG-2672][DNBPLATMIG-2768][DNBPLATMIG-2769][DNBPLATMIG-2770] CDD ODD - Command and Control Configurator groups

  Background:
    Given I open environment

  @DNBPLATMIG-2369
  @DNBPLATMIG-2403
  @DNBPLATMIG-2672
  @DNBPLATMIG-2768
  @DNBPLATMIG-2769
  @DNBPLATMIG-2770
  Scenario: CDD Command and Control groups for all domains
    When I log into application by login: "test_user_ccc_cdd" and password: "Password1"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."
    Then I see menu option: "Command And Control->Configuration"
    Then I see menu option: "Command And Control->Export Configuration"
    Then I see menu option: "Command And Control->Import Configuration"
    Then I see menu option: "Command And Control->Reload Configuration"
    Then I see menu option: "Command And Control->Report Builder"
    Then I see menu option: "Command And Control->Metric Jobs"
    And I select menu option: "Command And Control->Configuration" to call screen
    And I click button with label: "Add Channel"
    And I see value: "AML - External" in dropdown list with name: "CHANNEL_DOMAIN_ID"
    And I see value: "AML - Manual" in dropdown list with name: "CHANNEL_DOMAIN_ID"
    And I see value: "AML - Suspicious Activity" in dropdown list with name: "CHANNEL_DOMAIN_ID"
    And I see value: "CDD - Customer Acceptance" in dropdown list with name: "CHANNEL_DOMAIN_ID"
    And I see value: "CDD - ODD" in dropdown list with name: "CHANNEL_DOMAIN_ID"
    And I see value: "WLM - Sanctions & PEP" in dropdown list with name: "CHANNEL_DOMAIN_ID"
    And I click button with label: "Cancel"
    And I logout from application
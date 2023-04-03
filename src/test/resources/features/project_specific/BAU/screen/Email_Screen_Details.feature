@ignore
@common
@P2
@EmailScreenBAU
Feature: [BAU][P2][DNBES-216][DNBES-208][DNBES-239] Email Screen Details

  Background:
    Given I open environment

  @DNBES-216
  @DNBES-208
  @DNBES-239
  Scenario: Email Screen - 3rd party email application and another email option (Apart form EIM form) is not working
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I store value in field: "ALERT_IDENTIFIER"
    And I select Content tab in Assemble and View Alert Information menu and go to: "Email"
    And I click icon button with hint: "Send email via EIM Form"
    And I see value: "amlnetreveal@dnb.no" in field: "CC_USER"
    And I see part of value: "[ALERT_IDENTIFIER]" in field: "SUBJECT"
    And I enter value: "annamaria.rybacka-kieruj@baesystems.com" to text field: "USER_EMAIL" in popup section
    And I enter value: "Test" to text field: "MESSAGE_BODY" in popup section
    And I click button with label: "Send" in popup section
    And I logout from application

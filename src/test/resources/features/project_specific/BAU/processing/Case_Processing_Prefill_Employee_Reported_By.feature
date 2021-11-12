@all
@common
@P2
@CasePrefillEmployeeBAU
Feature: [BAU][P2] Case Prefill Employee

  Background:
    Given I open environment

  @DNBES-18
  Scenario: Prefill the employee that has worked on an alert in the "reported by" field in the case
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create user with login: "ab123", firstName: "AB", lastName: "123", password: "Password1", groups: "Prg-NR_Denmark_LC_Case-DNB|Prg-NR_Denmark_LC_AML-DNB|Prg-NR_Login-DNB"
    And I logout from application
    Then I am on login page
    When I log into application by login: "ab123" and password: "Password1"
    And I create new Alert with alertDescription: "Test", type: "AML - Suspicious Activity", organizationUnit: "Denmark LC ", score: "99"
    Then I see value: "AB 123" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Link To New Case"
    Then I see value: "AB 123" in field: "ASSIGNED_TO"
    And I enter value: "TestD" to text field: "CASE_NARRATIVE"
    Then I see value: "ab123" in field: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Cancel"
#    And I click button with label: "Save"
#    Then I see value: "AD 123" in field: "ASSIGNED_TO"
    And I logout from application
    Then I am on login page


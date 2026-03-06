@all
@bau
@P2
@CasePrefillEmployeeBAU

Feature: [BAU][P2][DNBES-18] BAU - Case Prefill Employee

  Background:
    Given I open environment

  @DNBES-18
  Scenario: Prefill the employee that has worked on an alert in the "reported by" field in the case
    When I log into application by login: "admin" and password: "password"
    And I generate random value in variable: "login" with prefix: "ab"
    And I create user with login: "[login]", firstName: "AB", lastName: "123", password: "Password1", groups: "Prg-NR_Denmark_LC_Case-DNB|Prg-NR_Denmark_LC_AML-DNB|Prg-NR_Login-DNB|AML SA Investigation Group"
    And I logout from application
    When I log into application by login: "[login]" and password: "Password1"
    And I create new Alert with alertDescription: "Test", type: "AML - Suspicious Activity", organizationUnit: "Denmark LC", score: "99"
    Then I see value: "AB 123" in field: "pairRight fieldspan_AML__AssignedTo"
    And I click Key Action button with label: "Link To New Case"
    Then I see value: "AB 123" in field: "pairRight fieldspan_DNB_AML__AssignedTo"
    When I enter value: "TestD" to text field: "CASE_NARRATIVE"
    And I click button with label: "Cancel"
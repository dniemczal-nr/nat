@all
@common
@P2
@CaseNameProcessing
Feature: [Case][P2] Case Name processing

  Background:
    Given I open environment

  @DNBPLATMIG-3120
  Scenario Outline: [AC S1] Case Name - Case Name is not updating as Case id (Create Case manually)
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I see value: "New Case" in field: "CASE_NAME"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<orgunit>" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I see last: "4" characters as text: "<orgunit_code>" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    And I select value: "Germany LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Update Case Details"
    And I see last: "4" characters as text: "LCDE" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    And I logout from application

    Examples:
      | orgunit                 | orgunit_code |
      | Denmark LC              | LCDK         |
      | Finland LC              | LCFI         |
      | Germany SME             | SMDE         |
      | Norway Næringseiendom   | NENO         |
      | Other                   | OTHR         |
      | Shanghai SME            | SMCN         |
      | Singapore LC            | LCSG         |
      | Sweden PB               | PBSE         |
      | UK SME                  | SMGB         |
      | USA LC                  | LCUS         |

  @DNBPLATMIG-3120
  Scenario: [AC S1] Case Name - Case Name is not updating as Case id (Create Case from toolbar button)
    When I log into application by login: "admin" and password: "password"
    And I click icon button with hint: "Create New Case"
    And I see value: "New Case" in field: "CASE_NAME"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    And I see last: "4" characters as text: "LCNO" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    And I logout from application

  @DNBPLATMIG-3120
  Scenario Outline: [AC S1] Case Name - Case Name is not updating as Case id (Create Case via OneClick)
    When I log into application by login: "admin" and password: "password"
    And I click value: "<domain>" from toolbar button with name: "Create New Case"
    And I store value in field: "CASE_NAME"
    And I see last: "4" characters as text: "BANK" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    And I select value: "<orgunit>" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Update Case Details"
    And I see last: "4" characters as text: "<orgunit_code>" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    And I logout from application
    Examples:
      | domain                          | orgunit                 | orgunit_code |
      | AML - Manual                    | Denmark LC              | LCDK         |
      | AML - Suspicious Activity       | Germany PB              | PBDE         |
      | WLM                             | Norway Næringseiendom   | NENO         |
      | WLM - Sanctions & PEP screening | Shanghai LC             | LCCN         |
@all
@common
@P2
@CaseNameProcessing
Feature: [Case][P2][DNBPLATMIG-3120] Case Name processing

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3120
  Scenario Outline: [AC S1] Case Name is not updating as Case id (Create Case manually)
    When I select menu option: "My Work->My Cases->Create AML Case" to call screen
    Then I see value: "New Case" in field: "pairRight fieldspan_DNB_AML__CaseName"
    When I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<orgunit>" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase_select_tokenised_chosen"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    Then I see last: "4" characters as text: "<orgunit_code>" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    When I select value: "Germany LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Update Case Details"
    Then I see last: "4" characters as text: "LCDE" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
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
  Scenario: [AC S1] Case Name is not updating as Case id (Create Case from toolbar button)
    When I click icon button with hint: "Create New Case"
    Then I see value: "New Case" in field: "pairRight fieldspan_DNB_AML__CaseName"
    When I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase_select_tokenised_chosen"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    Then I see last: "4" characters as text: "LCNO" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    And I logout from application

  @DNBPLATMIG-3120
  Scenario Outline: [AC S1] Case Name is not updating as Case id (Create Case via OneClick)
    When I click arrow icon button with hint: "Create New Case" and choose text link: "<domain>"
    Then I see value: "New Case" in field: "pairRight fieldspan_DNB_AML__CaseName"
    When I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway LC" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase_select_tokenised_chosen"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    Then I see last: "4" characters as text: "BANK" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    When I select value: "<orgunit>" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Update Case Details"
    Then I see last: "4" characters as text: "<orgunit_code>" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
    And I logout from application

    Examples:
      | domain                          | orgunit                 | orgunit_code |
      | AML - Manual                    | Denmark LC              | LCDK         |
      | AML - Suspicious Activity       | Germany PB              | PBDE         |
      | WLM                             | Norway Næringseiendom   | NENO         |
      | WLM - Sanctions & PEP screening | Shanghai LC             | LCCN         |
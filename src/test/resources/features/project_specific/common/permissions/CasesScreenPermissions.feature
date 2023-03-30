@all
@common
@P2
@CasesScreenPermission
Feature: [Case][P2] Case Screen Permission

  Background:
    Given I open environment

  @DNBPLATMIG-3197
  Scenario: [AC S1] Case Screen Permission - Save button is missing in Narrative section
    When I log into application by login: "user_case_all_dom" and password: "Password1"
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway LC"
    And I enter value: "Test123" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save" in section name: "Narrative"
    And I select tab: "Narrative" in Assemble and View Case Information menu
    And I see value: "Test123" in field: "CASE_NARRATIVE"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I see value: "Test" in field: "CASE_NARRATIVE"
    And I logout from application

  @DNBPLATMIG-3006
  Scenario Outline: [AC S2] AML Controller Users with access to %ReadOnly_Case% groups are able to view Altinn Information section in a Case
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    When I log into application by login: "case_read_only" and password: "Password1"
    And I go to Case with id: "[CASE_NAME]"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."

    Examples:
      | domain                    |
      | AML - Suspicious Activity |
      | AML - External            |
      | CDD - Customer Acceptance |
      | CDD - ODD                 |
      | WLM - Sanctions & PEP     |

  @DNBPLATMIG-3006
  Scenario Outline: [AC S2] AML Controller Users with access to %ReadOnly_Case% groups are able to view Altinn Information section in a Case
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    When I log into application by login: "case_emp_read_only" and password: "Password1"
    And I go to Case with id: "[CASE_NAME]"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."

    Examples:
      | domain                  |
      | AML - Employee          |
      | AML - External Employee |
      | CDD - Employee          |
      | CDD - Employee          |
      | WLM - Employee          |

  @DNBPLATMIG-2971
  Scenario Outline: [AC S2] Incorrect Case details are displayed when User creates Employee Case on Org Unit to
  which it does not have permission to Case_Employee group
    When I log into application by login: "case_emp_denmark" and password: "Password1"
    And I click button with label: "Create New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    Then I see value: "<orgunit>" in dropdown list with name: "ORGANIZATION_UNIT"
    And I see value: "Shared" in dropdown list with name: "ORGANIZATION_UNIT"
    When I click button with label: "Save"
    Then I see value: "<orgunit>" in dropdown list with name: "ORGANIZATION_UNIT"
    And I see value: "Shared" in dropdown list with name: "ORGANIZATION_UNIT"
    And I go to Home Page
    And I click icon button with hint: "Create New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    Then I see value: "<orgunit>" in dropdown list with name: "ORGANIZATION_UNIT"
    And I see value: "Shared" in dropdown list with name: "ORGANIZATION_UNIT"
    When I click button with label: "Save"
    Then I see value: "<orgunit>" in dropdown list with name: "ORGANIZATION_UNIT"
    And I see value: "Shared" in dropdown list with name: "ORGANIZATION_UNIT"
    And I logout from application

    Examples:
      | domain                    | orgunit    |
      | AML - Manual              | Finland PB |
      | AML - Suspicious Activity | Finland PB |
      | AML - External            | Finland PB |
      | CDD - Customer Acceptance | Finland PB |
      | CDD - ODD                 | Finland PB |
      | WLM - Sanctions & PEP     | Finland PB |
      | AML - Employee            | Denmark PB |
      | AML - External Employee   | Denmark PB |
      | CDD - Employee            | Denmark PB |
      | ODD - Employee            | Denmark PB |
      | WLM - Employee            | Denmark PB |

  @DNBPLATMIG-2971
  @DNBPLATMIG-3215
  Scenario: [AC S4] Type/Sub-type to be default set as AML - Manual
    When I log into application by login: "3215a" and password: "Password1"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I see value: "AML - Manual" in field: "DOMAIN_ID"
    And I enter value: "Test Narrative" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    Then I see warning containing message: "You do not have sufficient privileges to Create Case with selected Domain and Organization Unit."
    And I see following values in field
      | VALUE                     | FIELD NAME |
      | AML - Employee            | DOMAIN_ID  |
      | AML - External            | DOMAIN_ID  |
      | AML - External Employee   | DOMAIN_ID  |
      | AML - Manual              | DOMAIN_ID  |
      | AML - Suspicious Activity | DOMAIN_ID  |
      | CDD - Employee            | DOMAIN_ID  |
      | ODD - Employee            | DOMAIN_ID  |
      | WLM - Employee            | DOMAIN_ID  |
    When I select value: "CDD - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE     | FIELD NAME        |
      | Norway PB | ORGANIZATION_UNIT |
      | Norway PM | ORGANIZATION_UNIT |
      | Shared    | ORGANIZATION_UNIT |
    When I select value: "ODD - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE     | FIELD NAME        |
      | Norway PB | ORGANIZATION_UNIT |
      | Norway PM | ORGANIZATION_UNIT |
      | Shared    | ORGANIZATION_UNIT |
    When I select value: "WLM - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE     | FIELD NAME        |
      | Norway PB | ORGANIZATION_UNIT |
      | Norway PM | ORGANIZATION_UNIT |
      | Shared    | ORGANIZATION_UNIT |
    When I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "Test Narrative" to text field: "CASE_NARRATIVE"
    And I select value: "Norway PB" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    Then I see warning containing message: "You do not have sufficient privileges to Create Case with selected Domain and Organization Unit."
    When I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "Test Narrative" to text field: "CASE_NARRATIVE"
    And I select value: "Shared" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    Then I see warning containing message: "You do not have sufficient privileges to Create Case with selected Domain and Organization Unit."
    And I logout from application
    When I log into application by login: "3215b" and password: "Password1"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I enter value: "Test Narrative" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    When I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Finland PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "AML - External" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "AML - External Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Finland PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "CDD - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Finland PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "ODD - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Finland PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "WLM - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Finland PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    When I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in field
      | VALUE      | FIELD NAME        |
      | Denmark PB | ORGANIZATION_UNIT |
      | Shared     | ORGANIZATION_UNIT |
    Then I logout from application



@all
@common
@P2
@CasesScreenPermission
Feature: [Case][P2] Common - Case Screen Permission

  Background:
    Given I open environment

  @DNBPLATMIG-3197
  Scenario Outline: [AC S1][DNBPLATMIG-3197] Save button is missing in Narrative section
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway LC"
    And I enter value: "Test123" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save" in section name: "Narrative"
    And I select tab: "Narrative" in Assemble and View Case Information menu
    Then I see value: "Test123" in text field: "CASE_NARRATIVE"
    When I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    Then I see value: "Test" in text field: "CASE_NARRATIVE"
    And I logout from application

    Examples:
      | user              |
      | user_case_all_dom |

  @DNBPLATMIG-3006
  Scenario Outline: [AC S2][DNBPLATMIG-3006] AML Controller Users with access to %ReadOnly_Case% groups are able to view Altinn Information section in a Case
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    When I log into application by login: "<secondUser>" and password: "<password>"
    And I go to Case with id: "[CASE_NAME]"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."

    Examples:
      | domain                    | secondUser         | password  |
      | AML - Suspicious Activity | case_read_only     | Password1 |
      | AML - External            | case_read_only     | Password1 |
      | CDD - Customer Acceptance | case_read_only     | Password1 |
      | CDD - ODD                 | case_read_only     | Password1 |
      | WLM - Sanctions & PEP     | case_read_only     | Password1 |
      | AML - Employee            | case_emp_read_only | Password1 |
      | AML - External Employee   | case_emp_read_only | Password1 |
      | CDD - Employee            | case_emp_read_only | Password1 |
      | CDD - Employee            | case_emp_read_only | Password1 |
      | WLM - Employee            | case_emp_read_only | Password1 |


  @DNBPLATMIG-2971
  Scenario Outline: [AC S2][DNBPLATMIG-2971] Incorrect Case details are displayed when User creates Employee Case on Org Unit to
  which it does not have permission to Case_Employee group
    When I log into application by login: "<user>" and password: "Password1"
    And I create user with login: "<user>", firstName: "Case", lastName: "emp_denmark", password: "Password1", groups: "Prg-NR_Denmark_PB_Case_Employee-DNB|Prg-NR_Finland_PB_Case-DNB|Prg-NR_Login-DNB" if I can't login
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
      | user             | domain                    | orgunit    |
      | case_emp_denmark | AML - Manual              | Finland PB |
      | case_emp_denmark | AML - Suspicious Activity | Finland PB |
      | case_emp_denmark | AML - External            | Finland PB |
      | case_emp_denmark | CDD - Customer Acceptance | Finland PB |
      | case_emp_denmark | CDD - ODD                 | Finland PB |
      | case_emp_denmark | WLM - Sanctions & PEP     | Finland PB |
      | case_emp_denmark | AML - Employee            | Denmark PB |
      | case_emp_denmark | AML - External Employee   | Denmark PB |
      | case_emp_denmark | CDD - Employee            | Denmark PB |
      | case_emp_denmark | ODD - Employee            | Denmark PB |
      | case_emp_denmark | WLM - Employee            | Denmark PB |

      #dnbplatmig3215a groups:
      #Prg-NR_Login-DNB
      #Prg-NR_Norway_PB_AML-DNB
      #Prg-NR_Norway_PB_Case_Employee-DNB
      #Prg-NR_Norway_PM_Case_Employee-DNB

      #dnbplatmig3215 groups:
      #Prg-NR_Login-DNB
      #Prg-NR_Denmark_PB_Case-DNB
      #Prg-NR_Denmark_PB_Case_Employee-DNB
      #Prg-NR_Finland_PB_Case_Employee-DNB
  @DNBPLATMIG-2971
    @DNBPLATMIG-3215
  Scenario Outline: [AC S4][DNBPLATMIG-2971][DNBPLATMIG-3215] Type/Sub-type to be default set as AML - Manual - Creating case validation
    When I log into application by login: "<user>" and password: "Password1"
    And I create user with login: "<user>", firstName: "Dnbplatmig", lastName: "<lastName>", password: "Password1", groups: "Prg-NR_Login-DNB|<groups>" if I can't login
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    Then I assert that value: "AML - Manual" is selected in dropdown list with name: "DOMAIN_ID"
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | AML - Employee            | DOMAIN_ID           |
      | AML - External            | DOMAIN_ID           |
      | AML - External Employee   | DOMAIN_ID           |
      | AML - Manual              | DOMAIN_ID           |
      | AML - Suspicious Activity | DOMAIN_ID           |
      | CDD - Employee            | DOMAIN_ID           |
      | ODD - Employee            | DOMAIN_ID           |
      | WLM - Employee            | DOMAIN_ID           |
    When I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I enter value: "Test Narrative" to text field: "CASE_NARRATIVE"
    And I select value: "<value>" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | user            | lastName | groups                                                                                               | message                                                                                          | value     |
      | dnbplatmig3215a | 3215a    | Prg-NR_Norway_PB_AML-DNB\|Prg-NR_Norway_PB_Case_Employee-DNB\|Prg-NR_Norway_PM_Case_Employee-DNB     | You do not have sufficient privileges to Create Case with selected Domain and Organization Unit. | Norway PB |
      | dnbplatmig3215a | 3215a    | Prg-NR_Norway_PB_AML-DNB\|Prg-NR_Norway_PB_Case_Employee-DNB\|Prg-NR_Norway_PM_Case_Employee-DNB     | You do not have sufficient privileges to Create Case with selected Domain and Organization Unit. | Shared    |
      | dnbplatmig3215  | 3215     | Prg-NR_Denmark_PB_Case-DNB\|Prg-NR_Denmark_PB_Case_Employee-DNB\|Prg-NR_Finland_PB_Case_Employee-DNB | Workflow action completed.                                                                       | Shared    |

  @DNBPLATMIG-2971
    @DNBPLATMIG-3215
  Scenario Outline: [AC S4][DNBPLATMIG-2971][DNBPLATMIG-3215] Type/Sub-type to be default set as AML - Manual - dnbplatmig3215a dropdown validation
    When I log into application by login: "dnbplatmig3215a" and password: "Password1"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE     | DROPDOWN FIELD NAME |
      | Norway PB | ORGANIZATION_UNIT   |
      | Norway PM | ORGANIZATION_UNIT   |
      | Shared    | ORGANIZATION_UNIT   |
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain         |
      | CDD - Employee |
      | ODD - Employee |
      | WLM - Employee |

  @DNBPLATMIG-2971
  @DNBPLATMIG-3215
  Scenario: [AC S4][DNBPLATMIG-2971][DNBPLATMIG-3215] Type/Sub-type to be default set as AML - Manual - dnbplatmig3215 dropdown validation
    When I log into application by login: "dnbplatmig3215" and password: "Password1"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Finland PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "AML - External" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "AML - External Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Finland PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "CDD - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Finland PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "ODD - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Finland PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "WLM - Employee" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Finland PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    Then I see following values in dropdown field
      | VALUE      | DROPDOWN FIELD NAME |
      | Denmark PB | ORGANIZATION_UNIT   |
      | Shared     | ORGANIZATION_UNIT   |
    When I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-1990
    @DNBPLATMIG-2367
    @DNBPLATMIG-2011
  Scenario Outline: [DNBPLATMIG-1990][DNBPLATMIG-2367][DNBPLATMIG-2011] Test for Home Page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_casereadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "<homePage>" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    And I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application

    Examples:
      | homePage                 |
      | DNB_GenericHomePage      |

  @DNBPLATMIG-2367
  @DNBPLATMIG-1990
  @DNBPLATMIG-2011
  Scenario: Key Actions no permission
    When I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I do not see any key actions
    And I logout from application


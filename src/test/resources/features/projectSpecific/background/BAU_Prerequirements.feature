@all
@bau_Prerequirements

  # Feature file dedicated for sending messages related to package BAU. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: AML - prerequirements

  Background:
    Given I open environment

  @bau_CreateAlert
  Scenario Outline: Create alert
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Alert with alertDescription: "<description>", type: "<type>", organizationUnit: "<orgUnit>", score: "99"
    And I logout from application

    Examples:
      | user  | password | description              | type                      | orgUnit        |
      | admin | password | DNBES-17 All Alerts      | AML - Suspicious Activity | Norway SME     |
      | admin | password | DNBES-17 Home Page       | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBES-17 Open AML Alerts | AML - Suspicious Activity | Norway Eiendom |

  @bau_CreateCase
  Scenario Outline: Create case
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Case with alternate identifier: "<altID>", type: "<type>", organizationUnit: "<orgUnit>"
    And I logout from application

    Examples:
      | user  | password | altID                    | type                      | orgUnit        |
      | admin | password | DNBES-17 All Alerts      | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBES-17 Open AML Alerts | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBES-88                 | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBES-24 AML             | AML - External Employee   | Norway Eiendom |
      | admin | password | DNBES-24 CDD             | CDD - Customer Acceptance | Norway Eiendom |
      | admin | password | DNBES-24 ODD             | ODD - Employee            | Norway Eiendom |
      | admin | password | DNBES-24 WLM             | WLM - Sanctions & PEP     | Norway Eiendom |
      | admin | password | DNBES-178-1              | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBES-178-2              | AML - Suspicious Activity | Norway Eiendom |

  @bau_CreateMinorGroup
  Scenario Outline: Create Minor Group
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "My Work->My Minor Groups->Create Minor Group" to call screen
    And I enter value: "<value>" to text field: "NAME"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | user  | password | value     |
      | admin | password | DNBES-259 |
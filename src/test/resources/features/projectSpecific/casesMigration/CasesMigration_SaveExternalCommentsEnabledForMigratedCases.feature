@all
@casesMigration
@P2
@CasesMigration_SaveExternalCommentsEnablesForMigratedCases

Feature: [CASESMIGRATION][P2][DNBPLATMIG-4318] Cases Migration - 'Save' External Comments button is Enabled for read-only users for Migrated Cases from Version 6.5

  Background:
    Given I open environment
    And I log into application by login: "testuser_casereadonly" and password: "Password1"

  @DNBPLATMIG-4318
  Scenario: [AC S12] 'Save' External Comments button is Enabled for read-only users for Migrated Cases from Version 6.5
    When I go to Case with name: "(H) KOMOROWSKI, Bronislaw"
    And I click on tab with part of label: "Add"
    And I click button with label: "External Comment"
    Then I check if following fields are editable
      | FIELD NAME           | IS EDITABLE | ROW NUMBER | SECTION NAME     |
      | DNB_EXTERNAL_COMMENT | N           | 1          | External Comment |
    And I see html attribute: disabledButton in button with label: "Save"
    And I logout from application
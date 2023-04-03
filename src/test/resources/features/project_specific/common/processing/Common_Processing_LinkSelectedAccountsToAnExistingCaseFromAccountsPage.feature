@all
@common
@P2
@Common_LinkSelectedAccountsToAnExistingCaseFromAccountsPage
Feature: [COMMON][P2][DNBPLATMIG-4332] Processing - User is able to link customer from mass action 'Link selected account(s) to an existing case' in back office under account section

  Background:
    Given I open environment

  @DNBPLATMIG-4332
  Scenario Outline: [AC S12] User is able to link customer from mass action 'Link selected account(s) to an existing case' in back office under account section
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Case with narrativeCase: "AT Comment", type: "AML - Manual", organizationUnit: "Bank"
    And I select menu option: "Back Office->Accounts" to call screen
    And I enter value: "* " to text field: "ACCOUNT_NAME"
    And I click button with label: "Search"
    And I select "2" checkboxes not for assigned user "-" from section with name "Matching Accounts"
    And I click icon button with hint: "Link selected account(s) to an existing case"
    Then I see page with title: "EIM: Search Cases"
    When I enter value: "C%" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on first link in field "SELECT_CASE" in section name: "Matching Cases"
    Then I see warning containing message: "DNBWRN5600 - Linked Accounts have to be linked to Customer who is assigned to the Current Case"
    And I logout from application

    Examples:
      | user  | password |
      | admin | password |



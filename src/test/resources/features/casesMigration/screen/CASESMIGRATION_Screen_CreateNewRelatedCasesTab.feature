@all
@common
@P2
@CM_CreateNewRelatedCasesTab
Feature: [CASESMIGRATION][P2] Screen - Create new "related cases" tab in case migration cases

  Background:
    Given I open environment

  @DNBPLATMIG-4110
  Scenario Outline: [AC S12] Create new "related cases" tab in case migration cases
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Case with name: "<caseName>"
    Then I see page with title: "<caseName>"
    When I click on tab with part of label: "Related cases"
    Then I see following headers in table in section
      | HEADER NAME          | SECTION NAME |
      | Case Name            | RelatedCases |
      | Status               | RelatedCases |
      | Assigned To          | RelatedCases |
      | Type/Sub-Type        | RelatedCases |
      | Case Age             | RelatedCases |
      | Priority             | RelatedCases |
      | Last Changed By      | RelatedCases |
      | Last Changed By Date | RelatedCases |
      | Risk                 | RelatedCases |
      | Case ID              | RelatedCases |
    And I see following tabs
      | TAB NAME      |
      | Persons       |
      | Organizations |
    When I click on tab with part of label: "<tabName>"
    And I click on first link in field "<fieldTabName>" in section name: "<tabName>"
    Then I see tab with part label: "Cases"
    And I see following values in table
      | VALUE      | FIELD NAME | ROW NUMBER | SECTION NAME |
      | <caseName> | CASE_NAME  | <rowNo>    | Cases        |
    When I click icon button with hint: "Back"
    Then I see page with title: "<caseName>"
    And I logout from application

    Examples:
      | user  | password | caseName          | tabName       | fieldTabName                                      | rowNo |
      | admin | password | (H) Leiv Erdal    | Persons       | cell_H_ALTINN_field_Pers_CLst_PersName_n_text_DNB | 3     |
      | admin | password | (H) Haavi, Emilie | Organizations | cell_H_ALTINN_field_Org_CLst_OrgName_n_text_DNB   | 1     |
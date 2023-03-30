@ignore
@common
@P2
@UNDONE
@CASESMIGRATION_AltInnAcceptedTimestampCol

Feature: [CASESMIGRATION][P2][DNBPLATMIG-4615] Screen - Want a new column for Altinn Accepted Timestamp when in comments from previous investigations

  Background:
    Given I open environment

  @DNBPLATMIG-4615
  Scenario Outline: [AC S14] Want a new column for Altinn Accepted Timestamp when in comments from previous investigations
    When I run DB update: "UPDATE H_Cases SET DNB_External_Comment='<externalComment>' WHERE Case_Key='<caseKey>'"
    And I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "Comments from previous investigations"
    Then I see following columns in section
      | COLUMN NAME               | SECTION NAME                          |
      | Case ID                   | Comments from previous investigations |
      | Case Name                 | Comments from previous investigations |
      | External Comment          | Comments from previous investigations |
      | Org Unit                  | Comments from previous investigations |
      | Status                    | Comments from previous investigations |
      | Altinn Accepted Timestamp | Comments from previous investigations |
      | Action Timestamp          | Comments from previous investigations |
    And I see following values in table
      | VALUE             | FIELD NAME      | ROW NUMBER | SECTION NAME                          |
      | <caseName>        | CaseName        | 1          | Comments from previous investigations |
      | <externalComment> | ExternalComment | 1          | Comments from previous investigations |
    # 5 Check that the data in the new column is the same as in Case Details screen?


    Examples:
      | custID      | caseKey | caseName              | externalComment |
      | 92010500000 | 44052   | (H) Kalland, Ragnhild | test            |




@all
@casesMigration
@P2
@CASESMIGRATION_AltInnAcceptedTimestampCol

Feature: [CASESMIGRATION][P2][DNBPLATMIG-4615] Cases Migration - Want a new column for Altinn Accepted Timestamp when in comments from previous investigations

  Background:
    Given I open environment
    And I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"

  @DNBPLATMIG-4615_1
  Scenario Outline: [AC S14] Adding External Comment and validating it in Case Details Page
    When I go to Case with name: "<caseName>" and status: "Altinn Accepted"
    And I click on tab with label: "Add"
    And I click button with label: "External Comment"
    And I enter value: "<externalComment>" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    Then I see page with title: "Case Details:"
    When I click button with label: "External Comment"
    Then I see value: "<externalComment>" in text field: "DNB_EXTERNAL_COMMENT"
    And I see following values in table
      | VALUE             | FIELD NAME      | ROW NUMBER | SECTION NAME               |
      | Altinn Accepted   | CaseStatus      | 1          | External Comment Audit Log |
      | <externalComment> | ExternalComment | 1          | External Comment Audit Log |
    And I logout from application

    Examples:
      | caseName              | externalComment |
      | (H) Kalland, Ragnhild | Test            |

  @DNBPLATMIG-4615_2
  Scenario Outline: [AC S14] Validation in External Comment Table on Customer Details Page
    When I go to Customer with id: "<custID>"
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
      | VALUE             | FIELD NAME               | ROW NUMBER | SECTION NAME                          |
      | <caseName>        | CaseName                 | 1          | Comments from previous investigations |
      | <externalComment> | cell_DNB_ExternalComment | 1          | Comments from previous investigations |
    And I logout from application


    Examples:
      | custID      | caseName              | externalComment |
      | 92010500000 | (H) Kalland, Ragnhild | Test            |

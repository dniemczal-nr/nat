@all
@bau
@P2
@CaseWorkflowsBAU

Feature: [BAU][P2] BAU - Case Workflow

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBES-24
    @DNBPLATMIG-2989
  Scenario Outline: [AC S1][DNBES-24][DNBPLATMIG-2989] Altinn review status case can be closed and reopened in key actions
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
    And I create Altinn Report with caseReasons: "Annet"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.AML.CASE.STATUS.ALTINN_REVIEW.ACTIONS"
    When I click AML Key Action button with label: "Close"
    Then I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Not suspicious      | REASON_CODE         |
      | Other               | REASON_CODE         |
      | Previously reported | REASON_CODE         |
    When I click button with label: "Save"
    Then I see case status: "Closed"
    When I click AML Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    Then I see case status: "Altinn Review"
    And I logout from application

    Examples:
      | domain                    |
      | AML - External Employee   |
      | CDD - Customer Acceptance |
      | ODD - Employee            |
      | WLM - Sanctions & PEP     |

  @DNBES-23
  Scenario: [DNBES-23] Altinn accepted timestamp should be present
    When I select value: "TO_CHAR(SYSDATE, 'DD/MM/YYYY')" from "DUAL" where "1=1"
    When I create case with type: "AML - Suspicious Activity" and Submit to Altinn
    And I click element with label: "Case Details"
    Then I see value: "[TO_CHAR(SYSDATE, 'DD/MM/YYYY')]" in field: "pairRight fieldspan_DNB_ALT_CaseDetails_Timestamp"
    When I select Altinn Information tab in Assemble and View Case Information menu and go to: "Altinn Status"
    Then I see value: "[TO_CHAR(SYSDATE, 'DD/MM/YYYY')]" in field: "pairRight fieldspan_DNB_ALT_Timestamp"
    And I logout from application
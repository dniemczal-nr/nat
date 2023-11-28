@all
@wlm
@P2
@WLM_UpdateButtonInPEPRiskEvaluation
Feature: [WLM][P2][DNBPLATMIG-3979] WLM - Error is showing first click on Update button without making any changes on PEP risk evaluation screens Though it works fine on second click

  Background:
    Given I open environment

  @DNBPLATMIG-3979
  Scenario Outline: [AC S12] Error is showing first click on Update button without making any changes on PEP risk evaluation screens Though it works fine on second click - <checkReason>
    When I log into application by login: "<user>" and password: "<password>"
    And I select value: "ALERT_IDENTIFIER" from "ALERT_HEADER A JOIN WORKFLOW_WORKITEM W ON A.ALERT_KEY = W.ENTITY_KEY" where "<whereCondition>"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I click WLM Key Action button with label: "Assign To Me"
    And I run PEP Exclusion with data: label: "<label>", PEP Exclusion List: "<exclusionList>", Category: "<category>" and Comment
    And I run PEP Risk Relationship Evaluation with data: rows: "1" - "1", PEP Risk: "LOW RISK" and Comment
    And I click button with label: "Update"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I click button with label: "Update"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | user  | password | whereCondition                                                                                                                                                                                 | checkReason | label            | exclusionList                    | category          |
      # SELFPEP
      | admin | password | A.CHECK_NAME LIKE '%Self_Declared_PEP_Bank%' AND A.ALERT_TEXT NOT LIKE '%SANCTION%' AND A.ALERT_TEXT LIKE '%Self PEP%' AND A.SOURCE_SYSTEM = 'WLM BATCH' AND W.STATUS_ID='1011' AND ROWNUM = 1 | SELFPEP     | SELF PEP Matches | Confirmed Self Declared PEP list | International PEP |
      # PEP
      | admin | password | A.FIRST_REASON = 'PEP' AND A.ALERT_TEXT NOT LIKE '%Self PEP%' AND A.ALERT_TEXT NOT LIKE '%SANCTION%' AND W.STATUS_ID='1011' AND ROWNUM = 1                                                     | PEP         | PEP Matches      | Confirmed PEP list               | International PEP |


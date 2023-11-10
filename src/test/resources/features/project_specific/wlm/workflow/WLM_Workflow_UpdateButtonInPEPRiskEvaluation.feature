@all
@wlm
@P2
@WLM_UpdateButtonInPEPRiskEvaluation
Feature: [WLM][P2][DNBPLATMIG-3979] Workflow - Error is showing first click on Update button without making any changes on PEP risk evaluation screens Though it works fine on second click

  Background:
    Given I open environment

  @DNBPLATMIG-3979
  Scenario Outline: [AC S12] Error is showing first click on Update button without making any changes on PEP risk evaluation screens Though it works fine on second click
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter value: "WCR%" to text field: "ALERT_IDENTIFIER"
    And I open section with text: "Assignment Attributes" if it is not opened
    And I click radio button with value : "U" on field name: "ASSIGNMENT_STATUS"
    And I click button with label: "Search"
    And I add the "Check Reason" column to the result section on all alerts
    And I enter value: "<checkReason>" to filter field: "Check Reason"
    And I click on link with text: "Assign To Me"
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    And I run PEP Exclusion with data: label: "<label>", PEP Exclusion List: "<exclusionList>", Category: "<category>" and Comment
    And I run PEP Risk Relationship Evaluation with data: rows: "1" - "1", PEP Risk: "LOW RISK" and Comment
    And I click button with label: "Update"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I click button with label: "Update"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | user  | password | checkReason | label            | exclusionList                    | category          |
      | admin | password | SELFPEP     | SELF PEP Matches | Confirmed Self Declared PEP list | International PEP |
      | admin | password | PEP         | PEP Matches      | Confirmed PEP list               | International PEP |


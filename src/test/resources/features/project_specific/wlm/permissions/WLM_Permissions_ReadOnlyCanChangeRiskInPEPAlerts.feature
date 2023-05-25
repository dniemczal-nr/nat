@all
@common
@wlm
@P2
@WLM_ReadOnlyCanChangeRiskInPEPAlerts

Feature: [WLM][P2][DNBPLATMIG-4779] Permissions - Read only access gives access to change risk class in PEP alerts

  Background:
    Given I open environment

  @DNBPLATMIG-4779_Prerequirements
  Scenario Outline: [AC S12] Assigning alert to write permission user
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter value: "WCB*" to text field: "ALERT_IDENTIFIER"
    And I open section with text: "Assignment Attributes" if it is not opened
    And I click radio button with value : "U" on field name: "ASSIGNMENT_STATUS"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "WCB*" to text field: "ALERT_IDENTIFIER"
    And I enter value: "<custID>" to text field: "SUBJECT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link with text: "Assign To Me"
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    And I logout from application

    Examples:
      | user      | password  | custID      |
      | wlm_batch | Password1 | 12901050000 |


  @DNBPLATMIG-4779_1
  Scenario Outline: [AC S12] PEP Risk Relationship Evaluation by write permission user
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Alert with id: "WCB*" relating customerId: "<custID>" with view: "Watch List Manager" and assigned to: "<username>"
    And I run PEP Exclusion with data: label: "<label>", PEP Exclusion List: "<exclusionList>", Category: "<category>" and Comment
    And I run PEP Risk Relationship Evaluation with data: rows: "1" - "1", PEP Risk: "<PEPRisk>" and Comment
    And I logout from application

    Examples:
      | user      | password  | username  | custID      | label       | exclusionList      | category          | PEPRisk   |
      | wlm_batch | Password1 | WLM Batch | 12901050000 | PEP Matches | Confirmed PEP list | International PEP | HIGH RISK |

  @DNBPLATMIG-4779_2
  Scenario Outline: [AC S12] PEP Risk Relationship Evaluation by read-only permission user
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Alert with id: "WCB*" relating customerId: "<custID>" with view: "Watch List Manager" and assigned to: "<username>"
    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
    Then I check if following fields are editable
      | FIELD NAME     | IS EDITABLE | ROW NUMBER | SECTION NAME                     |
      | RelatedPEPRisk | N           | 1          | PEP Risk Relationship Evaluation |
      | CommentText    | N           | 1          | PEP Risk Relationship Evaluation |
    And I logout from application

    Examples:
      | user                  | password  | username  | custID      |
      | testuser_wlm_readonly | Password1 | WLM Batch | 12901050000 |
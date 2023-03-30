@ignore
@common
@UNDONE
@P2
@WLM_ReasonCodesForBlockPayment
Feature: [WLM][P2] Workflow - Reason codes for Block Payment workflow

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4548
    @DNBPLATMIG-4548_1
  Scenario Outline: [AC S12] Reason codes for Block Payment workflow - Request Block
    When I send "1" number of messages with name: "DNBPLATMIG-4548_WLMTransaction.xml"
    And I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    And I see value: "<accountNo>" in field: "AccountNo"
    When I run Request Block action
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    Then I see value: "Positive/true sanction or embargo hit" in dropdown field: "workflowReasonCode"
    And I do not see value: "Real hit" in dropdown field: "workflowReasonCode"
    And I run Block action with reason "Positive/true sanction or embargo hit - transaction frozen"
    Then I see page with title: "Home Page"
    And I logout from application

    Examples:
      | messageID                  | accountNo             |
      | 103#0#50055D5GGGFFFEFD#0#2 | REFACCTEST36120090105 |

  @DNBPLATMIG-4548_2
  Scenario Outline: [AC S12] Reason codes for Block Payment workflow - Customer rescoring
    When I go to Customer with id: "<custID>"
    Then I see page with title: "EIM: Customer: <custName>"
    When I run rescore on current customer
    And I wait and refresh after rescore
    And I click on tab with part of label: "Override"
    And I wait here for several seconds
    And I run test for following jira stories: "DNBPLATMIG-4786"
    Then I see following values in column in table
      | VALUE                                                                                   | COLUMN NAME                      | ROW NUMBER | SECTION NAME |
      | SC015 Confirmed transactions Sanction Stop                                              | cell_CDD_ContributionCheckName_1 | 1          | Override     |
      | Reason Code: R_DNB_WLM_WL_05 Positive/true sanction or embargo hit - transaction frozen | cell_CDD_ContributionInfo_1      | 1          | Override     |
    And I logout from application
    Examples:
      | custName            | custID      |
      | MOURAD ABOU DJARRAH | 10301050000 |

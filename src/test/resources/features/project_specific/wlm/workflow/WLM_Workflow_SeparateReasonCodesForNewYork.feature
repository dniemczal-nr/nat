@all
@common
@P1
@WLM_SeparateReasonCodesForNewYork
Feature: [WLM][P1] Workflow - Separate reason codes for new york

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4682
  @DNBPLATMIG-4682_1
  Scenario: [AC S13] Separate reason codes for new york - proofing Reason Codes
    When I select menu option: "Workflow Configurator->Workflows" to call screen
    And I click on tab with part of label: "Reason Codes"
    And I enter value: "DNB_WLM_US" to text field: "ELEMENT_CODE"
    And I click button with label: "Filter"
    And I see following values in table
      | VALUE          | FIELD NAME                          | ROW NUMBER | SECTION NAME |
      | DNB_WLM_US_001 | cell_sys_workflow_reason_code_field | 1          | Reason Code  |
      | DNB_WLM_US_002 | cell_sys_workflow_reason_code_field | 2          | Reason Code  |
      | DNB_WLM_US_003 | cell_sys_workflow_reason_code_field | 3          | Reason Code  |
      | DNB_WLM_US_004 | cell_sys_workflow_reason_code_field | 4          | Reason Code  |
      | DNB_WLM_US_005 | cell_sys_workflow_reason_code_field | 5          | Reason Code  |
      | DNB_WLM_US_006 | cell_sys_workflow_reason_code_field | 6          | Reason Code  |
      | DNB_WLM_US_007 | cell_sys_workflow_reason_code_field | 7          | Reason Code  |
      | DNB_WLM_US_008 | cell_sys_workflow_reason_code_field | 8          | Reason Code  |
      | DNB_WLM_US_009 | cell_sys_workflow_reason_code_field | 9          | Reason Code  |
      | DNB_WLM_US_010 | cell_sys_workflow_reason_code_field | 10         | Reason Code  |
    And I logout from application

  @DNBPLATMIG-4682_2
  Scenario Outline: [AC S13] Separate reason codes for new york- Message:Biden in Rzeszow
    When I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    And I select value: "Request Block" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I click on tab with part of label: "Alert Details"
    Then I see value: "Block Requested" in field: "pairRight fieldspan_WLM_AlertDetails_Status"
    When I select value: "Block" from dropdown list with name: "workflowActionId"
    Then I see following values in dropdown field
      | VALUE                                                                      | DROPDOWN FIELD NAME |
      | True Match, Transaction to be Blocked, S4                                  | workflowReasonCode  |
      | No Reply on Request, from bank to customer, Transaction to be Blocked, S4  | workflowReasonCode  |
      | Insufficient information, unable to mitigate match, S4                     | workflowReasonCode  |
      | True Match, Transaction to be Rejected, S4                                 | workflowReasonCode  |
      | No Reply on Request, from bank to customer, Transaction to be Rejected, S4 | workflowReasonCode  |
      | Rejected due to other financial crime, S4                                  | workflowReasonCode  |
    When I select value: "<reasonValue>" from dropdown list: "workflowReasonCode"
    And I click button with label: "Perform"
    Then I see page with title: "Add Entry to Blocked Payments SWIFT List"
    When I click button with label: "Save"
    And I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    Then I see following values in table
      | VALUE         | FIELD NAME           | ROW NUMBER | SECTION NAME |
      | Block         | cell_EIM_AuditAction | 1          | Audit Log    |
      | <reasonValue> | cell_EIM_AuditReason | 1          | Audit Log    |
    And I logout from application

    Examples:
      | messageID       | reasonValue                               |
      | Biden in Rzesz* | True Match, Transaction to be Blocked, S4 |

  @DNBPLATMIG-4682_3
  Scenario Outline: [AC S13] Separate reason codes for new york - Message:Bodo vs Lech
    When I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    And I select value: "Request Block" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I select value: "Block" from dropdown list with name: "workflowActionId"
    Then I do not see following values in dropdown field
      | VALUE                                                                      | DROPDOWN FIELD NAME |
      | True Match, Transaction to be Blocked, S4                                  | workflowReasonCode  |
      | No Reply on Request, from bank to customer, Transaction to be Blocked, S4  | workflowReasonCode  |
      | Insufficient information, unable to mitigate match, S4                     | workflowReasonCode  |
      | True Match, Transaction to be Rejected, S4                                 | workflowReasonCode  |
      | No Reply on Request, from bank to customer, Transaction to be Rejected, S4 | workflowReasonCode  |
      | Rejected due to other financial crime, S4                                  | workflowReasonCode  |
    When I select value: "<reasonValue>" from dropdown list: "workflowReasonCode"
    And I click button with label: "Perform"
    And I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    Then I see following values in table
      | VALUE         | FIELD NAME           | ROW NUMBER | SECTION NAME |
      | Block         | cell_EIM_AuditAction | 1          | Audit Log    |
      | <reasonValue> | cell_EIM_AuditReason | 1          | Audit Log    |
    And I logout from application

    Examples:
      | messageID    | reasonValue                                                |
      | Bodo vs Lech | Positive/true sanction or embargo hit - transaction frozen |

  @DNBPLATMIG-4682_4
  Scenario Outline: [AC S13] Separate reason codes for new york - Message:New York-Chicago-Seattle
    When I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    And I select value: "Release" from dropdown list with name: "workflowActionId"
    Then I see following values in dropdown field
      | VALUE                                                     | DROPDOWN FIELD NAME |
      | False Positive, clearly resolvable, S1                    | workflowReasonCode  |
      | Partial Match, No Sanctions Match, S2                     | workflowReasonCode  |
      | No Sanctions Match, Bank/Customer Reach out conducted, S3 | workflowReasonCode  |
      | No Sanctions Match, FIU or AMLCO Approval required, S3    | workflowReasonCode  |
    When I select value: "<reasonValue>" from dropdown list: "workflowReasonCode"
    And I click button with label: "Perform"
    And I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    Then I see following values in table
      | VALUE         | FIELD NAME           | ROW NUMBER | SECTION NAME |
      | Release       | cell_EIM_AuditAction | 1          | Audit Log    |
      | <reasonValue> | cell_EIM_AuditReason | 1          | Audit Log    |
    And I logout from application

    Examples:
      | messageID                | reasonValue                            |
      | New York-Chicago-Seattle | False Positive, clearly resolvable, S1 |

  @DNBPLATMIG-4682_5
  Scenario Outline: [AC S13] Separate reason codes for new york - Message:Oslo-Bergen-Trondheim
    When I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    And I select value: "Release" from dropdown list with name: "workflowActionId"
    Then I do not see following values in dropdown field
      | VALUE                                                     | DROPDOWN FIELD NAME |
      | False Positive, clearly resolvable, S1                    | workflowReasonCode  |
      | Partial Match, No Sanctions Match, S2                     | workflowReasonCode  |
      | No Sanctions Match, Bank/Customer Reach out conducted, S3 | workflowReasonCode  |
      | No Sanctions Match, FIU or AMLCO Approval required, S3    | workflowReasonCode  |
    When I select value: "<reasonValue>" from dropdown list: "workflowReasonCode"
    And I click button with label: "Perform"
    And I go to alert details related to message "<messageID>" and store alert ID in ALERT_IDENTIFIER
    Then I see following values in table
      | VALUE         | FIELD NAME           | ROW NUMBER | SECTION NAME |
      | Release       | cell_EIM_AuditAction | 1          | Audit Log    |
      | <reasonValue> | cell_EIM_AuditReason | 1          | Audit Log    |
    And I logout from application

    Examples:
      | messageID             | reasonValue                    |
      | Oslo-Bergen-Trondheim | False match, but potential hit |




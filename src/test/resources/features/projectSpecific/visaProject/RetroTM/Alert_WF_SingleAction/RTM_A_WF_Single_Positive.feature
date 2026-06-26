#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_WFA_SINGLE @Visa_RTM @Visa_RTM_Alert_SingleAction @Visa_Workflows
Feature: Verify single action workflow for Retro TM alert

  Background:
    Given I open NetReveal Environment

  @Outline_RtmSingleA
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Due Date          | default            |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Open the first non locked alert with status "<fromStatus>" on All Alerts Page
    When I select key action "<keyAction>" on 'AML - Suspicious Activity B2BC' Alert Details Page
    And I verify the mandate for comment is "<isCommentMandatory>" and reason is "<isReasonMandatory>"
    And I verify that 'Action on Save' is "<isActionOnSavePresent>", validate available actions "<availableActions>" and select "<selectedActionOnSave>"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    And I create a new RTM case with following data if "<isCaseCreationReqd>" and save:
      | field             | value                         |
      | Case Name Prefix  | CaseWithAlert                 |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <organizationUnit>            |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    Then I validate workflow action completion message is displayed
    And I validate on alert details - alert status is "<toStatus>", assigned to is "<assignedTo>", closed by is "<closedBy>"
    And I validate Closed On timestamp in GMT if "<validateClosedOn>" is true
    When I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that below values are present on alert audit log row "1" if "true"
      | fieldName    | expectedValue   |
      | From Status  | <fromStatus>    |
      | To Status    | <toStatus>      |
      | Action       | <keyAction>     |
      | Performed By | <performedBy>   |
      | Comment      | <auditComment1> |
    Then I assert that below values are present on alert audit log row "2" if "<ifAudit2Reqd>"
      | fieldName    | expectedValue   |
      | From Status  | <fromStatus>    |
      | To Status    | <fromStatus>    |
      | Action       | <keyAction>     |
      | Performed By | <performedBy>   |
      | Comment      | <auditComment2> |

    Examples:
      | Jira Id    | user                | fromStatus                         | keyAction                          | toStatus                           | isCommentMandatory | isReasonMandatory | isActionOnSavePresent | availableActions                                       | selectedActionOnSave | assignedTo                          | performedBy                         | closedBy                 | validateClosedOn | typeSubType                    | organizationUnit | risk   | isCaseCreationReqd | isAlertCreationReqd | ifAudit2Reqd | auditComment1                      | auditComment2                |
      | VSAML-4085 | test_b2bc_aml_a_01  | Ready                              | Link to New Case                   | Case Linked                        | false              | false             | true                  | Go to case details, Get next alert, Stay on this alert | Stay on this alert   | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             | High   | true               | true                | true         | Change alert status to Case Linked | Linking alert, User Comment: |
      | VSAML-4084 | test_b2bc_aml_a_01  | Ready                              | Review Alert Information           | Review Alert Information           | false              | false             | false                 |                                                        |                      | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | true                | false        |                                    |                              |
      | VSAML-4704 | test_b2bc_aml_a_01  | Review Alert Information           | Transaction Review                 | Transaction Review                 | false              | false             | false                 |                                                        |                      | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4702 | test_b2bc_aml_a_01  | Transaction Review                 | RFI Raised                         | RFI Raised                         | false              | false             | false                 |                                                        |                      | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4705 | test_b2bc_aml_a_01  | RFI Raised                         | Transaction Review                 | Transaction Review                 | false              | false             | false                 |                                                        |                      | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4703 | test_b2bc_aml_a_01  | Transaction Review                 | 2nd Level Review                   | 2nd Level Review                   | false              | false             | true                  | Get next alert, Stay on this alert                     | Stay on this alert   |                                     | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4105 | test_b2bc_aml_m_01  | 2nd Level Review                   | RFI Raised                         | RFI Raised                         | false              | false             | false                 |                                                        |                      | B2BC AML Manager 01 Test            | B2BC AML Manager 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4098 | test_b2bc_aml_a_01  | RFI Raised                         | Activity Appears to be Not Unusual | Activity Appears to be Not Unusual | false              | false             | false                 |                                                        |                      | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4099 | test_b2bc_aml_a_01  | Activity Appears to be Not Unusual | Closed                             | Closed                             | true               | true              | true                  | Get next alert, Stay on this alert                     | Stay on this alert   |                                     | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test | true             | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        | Test comment                       |                              |
      | VSAML-4126 | test_b2bc_aml_a_01  | Closed                             | Reopen                             | Transaction Review                 | false              | false             | false                 |                                                        |                      | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4710 | test_b2bc_aml_a_01  | Transaction Review                 | Activity Appears to be Unusual     | Activity appears to be Unusual     | false              | false             | false                 |                                                        |                      | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4111 | test_b2bc_aml_m_01  | Activity appears to be Unusual     | Chief Compliance Officer Review    | Chief Compliance Officer Review    | false              | false             | false                 |                                                        |                      |                                     | B2BC AML Manager 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4113 | test_b2bc_aml_co_01 | Chief Compliance Officer Review    | SAR Required                       | SAR Required                       | false              | false             | false                 |                                                        |                      | B2BC AML Compliance Officer 01 Test | B2BC AML Compliance Officer 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false               | false        |                                    |                              |
      | VSAML-4086 | test_b2bc_aml_a_01  | SAR Required                       | Link to New Case                   | Case Linked                        | false              | false             | true                  | Go to case details, Get next alert, Stay on this alert | Stay on this alert   | B2BC AML Analyst 01 Test            | B2BC AML Analyst 01 Test            |                          | false            | AML - Suspicious Activity B2BC | B2BC             | Medium | true               | false               | true         | Change alert status to Case Linked | Linking alert, User Comment: |


  @Outline_RtmSingleF
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Open the first non locked alert with status "<fromStatus>" on All Alerts Page
    When I select key action "<keyAction>" on 'AML - Suspicious Activity B2BC' Alert Details Page
    And I verify the mandate for comment is "<isCommentMandatory>" and reason is "<isReasonMandatory>"
    And I verify that 'Action on Save' is "<isActionOnSavePresent>", validate available actions "<availableActions>" and select "<selectedActionOnSave>"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    And I validate on alert details - alert status is "<toStatus>", assigned to is "<assignedTo>", closed by is "<closedBy>"
    And I validate Closed On timestamp in GMT if "<validateClosedOn>" is true
    When I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that below values are present on alert audit log row "1" if "true"
      | fieldName    | expectedValue |
      | From Status  | <toStatus>    |
      | To Status    | <toStatus>    |
      | Action       | <keyAction>   |
      | Performed By | <assignedTo>  |
    Then I assert that below values are present on alert audit log row "2" if "true"
      | fieldName    | expectedValue |
      | From Status  | <fromStatus>  |
      | To Status    | <toStatus>    |
      | Action       | <keyAction>   |
      | Performed By | <assignedTo>  |

    @Visa_KnownIssue @VSAML-5623
    Examples:
      | Jira Id    | user               | fromStatus  | keyAction | toStatus | isCommentMandatory | isReasonMandatory | isActionOnSavePresent | availableActions | selectedActionOnSave | assignedTo               | closedBy | validateClosedOn | typeSubType                    | organizationUnit |
      | VSAML-4091 | test_b2bc_aml_a_01 | Case Linked | Unlink    | Ready    | false              | false             | false                 |                  |                      | B2BC AML Analyst 01 Test |          | false            | AML - Suspicious Activity B2BC | B2BC             |


  @Outline_RtmSingleB
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value                          |
      | Type/Sub-Type     | AML - Suspicious Activity B2BC |
      | Organization Unit | B2BC                           |
      | Alert Source      | SM                             |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Open the first non locked alert with status "<fromStatus>" on All Alerts Page
    When I select key action "<keyAction>" on 'AML - Suspicious Activity B2BC' Alert Details Page
    And I verify the mandate for comment is "<isCommentMandatory>" and reason is "<isReasonMandatory>"
    And I verify that 'Action on Save' is "<isActionOnSavePresent>", validate available actions "<availableActions>" and select "<selectedActionOnSave>"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    When I click on Alert Management Tab
    Then I validate on alert details - alert status is "<toStatus>", assigned to is "<assignedTo>", closed by is "<closedBy>"
    And I validate Closed On timestamp in GMT if "<validateClosedOn>" is true
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that below fields value are present on Alert Audit Log page
      | fieldName   | expectedValue |
      | From Status | <fromStatus>  |
      | To Status   | <toStatus>    |
      | Action      | <keyAction>   |

    Examples:
      | Jira Id      | user                | fromStatus                      | keyAction                          | toStatus                           | isCommentMandatory | isReasonMandatory | isActionOnSavePresent | availableActions                   | selectedActionOnSave | assignedTo                          | closedBy                 | validateClosedOn |
      | R_VSAML-4084 | test_b2bc_aml_m_01  | Ready                           | Review Alert Information           | Review Alert Information           | false              | false             | false                 |                                    |                      | B2BC AML Manager 01 Test            |                          | false            |
      | R_VSAML-4704 | test_b2bc_aml_co_01 | Review Alert Information        | Transaction Review                 | Transaction Review                 | false              | false             | false                 |                                    |                      | B2BC AML Compliance Officer 01 Test |                          | false            |
      | R_VSAML-4702 | test_b2bc_aml_m_01  | Transaction Review              | RFI Raised                         | RFI Raised                         | false              | false             | false                 |                                    |                      | B2BC AML Manager 01 Test            |                          | false            |
      | VSAML-4094   | test_b2bc_aml_a_01  | RFI Raised                      | 2nd Level Review                   | 2nd Level Review                   | false              | false             | true                  | Get next alert, Stay on this alert | Stay on this alert   |                                     |                          | false            |
      | VSAML-4706   | test_b2bc_aml_co_01 | 2nd Level Review                | Transaction Review                 | Transaction Review                 | false              | false             | false                 |                                    |                      | B2BC AML Compliance Officer 01 Test |                          | false            |
      | R_VSAML-4710 | test_b2bc_aml_m_01  | Transaction Review              | Activity Appears to be Unusual     | Activity appears to be Unusual     | false              | false             | false                 |                                    |                      | B2BC AML Manager 01 Test            |                          | false            |
      | R_VSAML-4111 | test_b2bc_aml_co_01 | Activity appears to be Unusual  | Chief Compliance Officer Review    | Chief Compliance Officer Review    | false              | false             | false                 |                                    |                      |                                     |                          | false            |
      | VSAML-4116   | test_b2bc_aml_m_01  | Chief Compliance Officer Review | SAR Not Required                   | SAR Not Required                   | false              | false             | false                 |                                    |                      | B2BC AML Manager 01 Test            |                          | false            |
      | VSAML-4124   | test_b2bc_aml_m_01  | SAR Not Required                | Closed                             | Closed                             | true               | true              | true                  | Get next alert, Stay on this alert | Stay on this alert   |                                     | B2BC AML Manager 01 Test | true             |
      | R_VSAML-4126 | test_b2bc_aml_m_01  | Closed                          | Reopen                             | Transaction Review                 | false              | false             | false                 |                                    |                      | B2BC AML Manager 01 Test            |                          | false            |
      | VSAML-4701   | test_b2bc_aml_co_01 | Transaction Review              | Activity Appears to be Not Unusual | Activity Appears to be Not Unusual | false              | false             | false                 |                                    |                      | B2BC AML Compliance Officer 01 Test |                          | false            |


  @Outline_RtmSingleC
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "true"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Due Date          | default            |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I change "1" alerts from status "Ready" to status "SAR Required" if pre-requisite is "<preReq>" and logged in user "<user>"
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Open the first non locked alert with status "<fromStatus>" on All Alerts Page
    When I select key action "<keyAction>" on 'AML - Suspicious Activity B2BC' Alert Details Page
    And I select the first available case on Search Cases Page for org-unit "<organizationUnit>"
    And I verify the mandate for comment is "false" and reason is "false"
    And I verify that 'Action on Save' is "true", validate available actions "Go to case details, Get next alert, Stay on this alert" and select "Stay on this alert"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    And I validate on alert details - alert status is "<toStatus>", assigned to is "<assignedTo>", closed by is ""
    And I validate Closed On timestamp in GMT if "false" is true
    When I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that below values are present on alert audit log row "1" if "true"
      | fieldName    | expectedValue                      |
      | From Status  | <fromStatus>                       |
      | To Status    | <toStatus>                         |
      | Action       | <keyAction>                        |
      | Performed By | <assignedTo>                       |
      | Comment      | Change alert status to Case Linked |
    And I assert that below values are present on alert audit log row "2" if "true"
      | fieldName    | expectedValue                |
      | From Status  | <fromStatus>                 |
      | To Status    | <fromStatus>                 |
      | Action       | <keyAction>                  |
      | Performed By | <assignedTo>                 |
      | Comment      | Linking alert, User Comment: |

    Examples:
      | Jira Id    | user               | fromStatus   | keyAction             | toStatus    | assignedTo               | typeSubType                    | organizationUnit | preReq |
      | VSAML-4087 | test_b2bc_aml_a_01 | Ready        | Link to Existing Case | Case Linked | B2BC AML Analyst 01 Test | AML - Suspicious Activity B2BC | B2BC             | false  |
      | VSAML-4088 | test_b2bc_aml_m_01 | SAR Required | Link to Existing Case | Case Linked | B2BC AML Manager 01 Test | AML - Suspicious Activity B2BC | B2BC             | true   |


  @Outline_RtmSingleD
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "true"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Due Date          | default            |
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new RTM case with following data if "true" and save:
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <organizationUnit>            |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I change "1" alerts from status "Ready" to status "SAR Required" if pre-requisite is "<preReq>" and logged in user "<user>"
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Open the first non locked alert with status "<fromStatus>" on All Alerts Page
    When I select key action "<keyAction>" on 'AML - Suspicious Activity B2BC' Alert Details Page
    And I verify the mandate for comment is "false" and reason is "false"
    And I verify that 'Action on Save' is "true", validate available actions "Go to case details, Get next alert, Stay on this alert" and select "Stay on this alert"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    Then I validate on alert details - alert status is "<toStatus>", assigned to is "<assignedTo>", closed by is ""
    And I validate Closed On timestamp in GMT if "false" is true
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that below values are present on alert audit log row "1" if "true"
      | fieldName    | expectedValue                      |
      | From Status  | <fromStatus>                       |
      | To Status    | <toStatus>                         |
      | Action       | <keyAction>                        |
      | Performed By | <assignedTo>                       |
      | Comment      | Change alert status to Case Linked |
    And I assert that below values are present on alert audit log row "2" if "true"
      | fieldName    | expectedValue                |
      | From Status  | <fromStatus>                 |
      | To Status    | <fromStatus>                 |
      | Action       | <keyAction>                  |
      | Performed By | <assignedTo>                 |
      | Comment      | Linking alert, User Comment: |

    Examples:
      | Jira Id    | user               | fromStatus   | keyAction            | toStatus    | assignedTo               | typeSubType                    | organizationUnit | preReq | risk   |
      | VSAML-4089 | test_b2bc_aml_a_01 | Ready        | Link to Current Case | Case Linked | B2BC AML Analyst 01 Test | AML - Suspicious Activity B2BC | B2BC             | false  | Medium |
      | VSAML-4090 | test_b2bc_aml_m_01 | SAR Required | Link to Current Case | Case Linked | B2BC AML Manager 01 Test | AML - Suspicious Activity B2BC | B2BC             | true   | Low    |


  @Outline_RtmSingleE @Visa_Smoke
  Scenario: VSAML-4802 Verify Retro Transaction Monitoring alert workflow action "Create Alert" to status "Ready"
    Given I log into NetReveal as "test_b2bc_aml_a_01"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                          |
      | Type/Sub-Type     | AML - Suspicious Activity B2BC |
      | Description       | Manual Alert                   |
      | Organization Unit | B2BC                           |
      | Score             | 100                            |
      | Due Date          | default                        |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Ready" on Alert Details Page


  @Outline_RtmSingleG
  Scenario: VSAML-4708 Verify Retro Transaction Monitoring alert workflow from status "Case Linked" to status "Linked Closed"
    Given I log into NetReveal as "test_b2bc_aml_m_01"
    And I create a manual alert for RTM if "true"
      | field             | value                          |
      | Type/Sub-Type     | AML - Suspicious Activity B2BC |
      | Description       | Manual Alert                   |
      | Organization Unit | B2BC                           |
      | Score             | 100                            |
      | Due Date          | default                        |
    When I select key action "Link to New Case" on 'AML - Suspicious Activity B2BC' Alert Details Page
    And If "true" I select action on save as "Stay on this alert"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    And I create a new RTM case with following data if "true" and save:
      | field             | value                          |
      | Case Name Prefix  | CaseWithAlert                  |
      | Type/Sub-Type     | AML - Suspicious Activity B2BC |
      | Organization Unit | B2BC                           |
      | Risk              | High                           |
      | Case Reason       | Further Investigation on Case  |
    Then I validate workflow action completion message is displayed
    And I validate on alert details - alert status is "Case Linked", assigned to is "B2BC AML Manager 01 Test", closed by is ""
    When I click on case name in alert details
    Then I assert that Case status is "Ready" on Case Details Page
    When I change opened case status to "Closed"
    Then I assert that first current linked alert has status "Linked Closed" on Case Details Page
    When I click on first current linked alert on case details page
    Then I validate on alert details - alert status is "Linked Closed", assigned to is "", closed by is "B2BC AML Manager 01 Test"
    And I validate Closed On timestamp in GMT if "true" is true
    When I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that below values are present on alert audit log row "1" if "true"
      | fieldName    | expectedValue            |
      | From Status  | Case Linked              |
      | To Status    | Linked Closed            |
      | Action       | Closed                   |
      | Performed By | B2BC AML Manager 01 Test |
      | Comment      | Test comment             |


  @Outline_RtmSingleH
  Scenario: VSAML-4711 Verify Retro Transaction Monitoring alert workflow from status "Linked Closed" to status "Case Linked"
    Given I log into NetReveal as "test_b2bc_aml_m_01"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all cases created today
    And I filter case results by "Status" column with "Closed" value
    And I filter case results by "Case Name" column with "CaseWithAlert" value
    When I Open the first non locked case with status "Closed" on All Cases Page
    Then I assert that first current linked alert has status "Linked Closed" on Case Details Page
    When I select key action "Reopen" on 'AML - Suspicious Activity B2BC' Case Details Page
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    And I assert that first current linked alert has status "Case Linked" on Case Details Page
    When I click on first current linked alert on case details page
    Then I validate on alert details - alert status is "Case Linked", assigned to is "B2BC AML Manager 01 Test", closed by is ""
    When I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that below values are present on alert audit log row "1" if "true"
      | fieldName    | expectedValue            |
      | From Status  | Linked Closed            |
      | To Status    | Case Linked              |
      | Action       | Reopen                   |
      | Performed By | B2BC AML Manager 01 Test |

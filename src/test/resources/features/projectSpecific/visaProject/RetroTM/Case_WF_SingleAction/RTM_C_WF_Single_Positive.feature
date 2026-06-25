#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_WFA_SINGLE @Visa_RTM @Visa_RTM_Case_SingleAction @Visa_Workflows
Feature: Verify single action case workflow for Retro TM

  Background:
    Given I open NetReveal Environment

  @Outline_RtmCaseSingleA
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring case workflow action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I create a manual case for RTM if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <organizationUnit>            |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all cases created today
    And I filter case results by "Status" column with "<fromStatus>" value
#    And I filter case results by "Case Name" column with "" value
    And I Open the first non locked case with status "<fromStatus>" on All Cases Page
    When I select key action "<keyAction>" on 'AML - Suspicious Activity B2BC' Case Details Page
    And I verify the mandate for comment is "<isCommentMandatory>" and reason is "<isReasonMandatory>"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    And I validate on case details - case status is "<toStatus>", assigned to is "<assignedTo>", closed by is "<closedBy>"
    And I validate Closed On timestamp in GMT if "<validateClosedOn>" is true
    When I click on Audit button on Case Details Page
    And I sort the case audit log by date in descending order
    Then I assert that below values are present on case audit log row "1" if "true"
      | fieldName    | expectedValue |
      | From Status  | <fromStatus>  |
      | To Status    | <toStatus>    |
      | Action       | <keyAction>   |
      | Performed By | <performedBy> |

    Examples:
      | Jira Id    | user               | fromStatus                         | keyAction                          | toStatus                           | isCommentMandatory | isReasonMandatory | assignedTo               | performedBy              | closedBy                 | validateClosedOn | typeSubType                    | organizationUnit | risk | isCaseCreationReqd |
      | VSAML-4221 | test_b2bc_aml_a_01 | Ready                              | Review Case Information            | Review Case Information            | false              | false             | B2BC AML Analyst 01 Test | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             | High | true               |
      | VSAML-4222 | test_b2bc_aml_a_01 | Review Case Information            | Transaction Review                 | Transaction Review                 | false              | false             | B2BC AML Analyst 01 Test | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4223 | test_b2bc_aml_a_01 | Transaction Review                 | RFI Raised                         | RFI Raised                         | false              | false             | B2BC AML Analyst 01 Test | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4234 | test_b2bc_aml_a_01 | RFI Raised                         | 2nd Level Review                   | 2nd Level Review                   | false              | false             |                          | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4230 | test_b2bc_aml_m_01 | 2nd Level Review                   | RFI Raised                         | RFI Raised                         | false              | false             | B2BC AML Manager 01 Test | B2BC AML Manager 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4592 | test_b2bc_aml_a_01 | RFI Raised                         | Transaction Review                 | Transaction Review                 | false              | false             | B2BC AML Analyst 01 Test | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4226 | test_b2bc_aml_a_01 | Transaction Review                 | 2nd Level Review                   | 2nd Level Review                   | false              | false             |                          | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4593 | test_b2bc_aml_m_01 | 2nd Level Review                   | Transaction Review                 | Transaction Review                 | false              | false             | B2BC AML Manager 01 Test | B2BC AML Manager 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4224 | test_b2bc_aml_a_01 | Transaction Review                 | Activity Appears to be Not Unusual | Activity Appears to be Not Unusual | false              | false             | B2BC AML Analyst 01 Test | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4227 | test_b2bc_aml_a_01 | Activity Appears to be Not Unusual | Closed                             | Closed                             | true               | true              |                          | B2BC AML Analyst 01 Test | B2BC AML Analyst 01 Test | true             | AML - Suspicious Activity B2BC | B2BC             |      | false              |
      | VSAML-4240 | test_b2bc_aml_a_01 | Closed                             | Reopen                             | Review Case Information            | false              | false             | B2BC AML Analyst 01 Test | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |      | false              |


  @Outline_RtmCaseSingleB
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring case workflow action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I create a manual case for RTM if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <organizationUnit>            |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all cases created today
    And I change case status to "<fromStatus>" if pre-requisite is "<isChangeStatusReqd>" and logged in user "<user>"
    And I filter case results by "Status" column with "<fromStatus>" value
    And I Open the first non locked case with status "<fromStatus>" on All Cases Page
    When I select key action "<keyAction>" on 'AML - Suspicious Activity B2BC' Case Details Page
    And I verify the mandate for comment is "<isCommentMandatory>" and reason is "<isReasonMandatory>"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    And I validate on case details - case status is "<toStatus>", assigned to is "<assignedTo>", closed by is "<closedBy>"
    And I validate Closed On timestamp in GMT if "<validateClosedOn>" is true
    When I click on Audit button on Case Details Page
    And I sort the case audit log by date in descending order
    Then I assert that below values are present on case audit log row "1" if "true"
      | fieldName    | expectedValue |
      | From Status  | <fromStatus>  |
      | To Status    | <toStatus>    |
      | Action       | <keyAction>   |
      | Performed By | <performedBy> |

    Examples:
      | Jira Id    | user               | fromStatus                      | keyAction                          | toStatus                           | isCommentMandatory | isReasonMandatory | assignedTo               | performedBy              | closedBy                 | validateClosedOn | typeSubType                    | organizationUnit | risk   | isCaseCreationReqd | isChangeStatusReqd |
      | VSAML-4225 | test_b2bc_aml_m_01 | Transaction Review              | Activity Appears to be Unusual     | Activity Appears to be Unusual     | false              | false             | B2BC AML Manager 01 Test | B2BC AML Manager 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             | Medium | true               | true               |
      | VSAML-4233 | test_b2bc_aml_a_01 | Activity Appears to be Unusual  | Chief Compliance Officer Review    | Chief Compliance Officer Review    | false              | false             |                          | B2BC AML Analyst 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false              |
      | VSAML-4235 | test_b2bc_aml_m_01 | Chief Compliance Officer Review | SAR Not Required                   | SAR Not Required                   | false              | false             | B2BC AML Manager 01 Test | B2BC AML Manager 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             |        | false              | false              |
      | VSAML-4237 | test_b2bc_aml_a_01 | SAR Not Required                | Closed                             | Closed                             | true               | true              |                          | B2BC AML Analyst 01 Test | B2BC AML Analyst 01 Test | true             | AML - Suspicious Activity B2BC | B2BC             |        | false              | false              |
      | VSAML-4236 | test_b2bc_aml_m_01 | Chief Compliance Officer Review | SAR Required                       | SAR Required                       | false              | false             | B2BC AML Manager 01 Test | B2BC AML Manager 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             | Low    | true               | true               |
      | VSAML-4229 | test_b2bc_aml_m_01 | RFI Raised                      | Activity Appears to be Not Unusual | Activity Appears to be Not Unusual | false              | false             | B2BC AML Manager 01 Test | B2BC AML Manager 01 Test |                          | false            | AML - Suspicious Activity B2BC | B2BC             | High   | true               | true               |


  @Outline_RtmCaseSingleC
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring case workflow action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I create a manual case for RTM if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <organizationUnit>            |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all cases created today
    And I change case status to "<fromStatus>" if pre-requisite is "<isChangeStatusReqd>" and logged in user "<user>"
    And I filter case results by "Status" column with "<fromStatus>" value
    And I Open the first non locked case with status "<fromStatus>" on All Cases Page
    When I select key action "<keyAction>" on 'AML - Suspicious Activity B2BC' Case Details Page
    Then I validate workflow action completion message is displayed
    When I click back button present on the Page
    And I validate on case details - case status is "<toStatus>", assigned to is "<assignedTo>", closed by is "<closedBy>"
    And I validate Closed On timestamp in GMT if "false" is true
    When I click on Audit button on Case Details Page
    And I sort the case audit log by date in descending order
    Then I assert that below values are present on case audit log row "1" if "true"
      | fieldName    | expectedValue |
      | From Status  | <fromStatus>  |
      | To Status    | <toStatus>    |
      | Action       | <keyAction>   |
      | Performed By | <assignedTo>  |

    Examples:
      | Jira Id    | user                | fromStatus   | keyAction                | toStatus              | assignedTo                          | closedBy | typeSubType                    | organizationUnit | risk   | isCaseCreationReqd | isChangeStatusReqd |
      | VSAML-4667 | test_b2bc_aml_co_01 | Ready        | Create FinCEN Disclosure | Disclosure Determined | B2BC AML Compliance Officer 01 Test |          | AML - Suspicious Activity B2BC | B2BC             | Medium | true               | false              |
      | VSAML-4668 | test_b2bc_aml_co_01 | SAR Required | Create FinCEN Disclosure | Disclosure Determined | B2BC AML Compliance Officer 01 Test |          | AML - Suspicious Activity B2BC | B2BC             | High   | true               | true               |


  @Outline_RtmCaseSingleD @Visa_Smoke
  Scenario: VSAML-4219 Verify Retro Transaction Monitoring case creation to status "Ready"
    Given I log into NetReveal as "test_b2bc_aml_a_01"
    When I create a manual case for RTM if "true"
      | field             | value                          |
      | Case Name Prefix  | ManualCase                     |
      | Type/Sub-Type     | AML - Suspicious Activity B2BC |
      | Organization Unit | B2BC                           |
      | Risk              | Low                            |
      | Case Reason       | Further Investigation on Case  |
    Then I validate workflow action completion message is displayed
    And I assert that Case status is "Ready" on Case Details Page

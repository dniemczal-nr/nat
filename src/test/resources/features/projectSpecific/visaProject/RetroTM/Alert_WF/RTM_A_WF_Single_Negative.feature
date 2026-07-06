#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_WFA_SINGLE @Visa_RTM @Visa_RTM_Alert_SingleAction @Visa_Workflows @Visa_RTM_Alert_SingleAction_Negative
Feature: Verify negative scenarios for single action workflow for Retro TM alert

  Background:
    Given I open NetReveal Environment

  @Outline_RtmSingleNegativeA @Amit_123
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow action "<keyAction>" from status "<fromStatus>" to status "<keyAction>" is not allowed for <user> user
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | SM                 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I change an alert from status "Ready" to status "<fromStatus>" if pre-requisite is "<preReq>" and logged in user "<user>"
    When I filter the results by "Status" column with "<fromStatus>" value
    And I Open the first non locked alert with status "<fromStatus>" on All Alerts Page
    Then I assert that Key Action "<keyAction>" is not present on Alert Details Page

    Examples:
      | Jira Id    | user               | fromStatus       | keyAction                      | typeSubType                    | organizationUnit | preReq |
      | VSAML-4106 | test_b2bc_aml_a_01 | 2nd Level Review | RFI Raised                     | AML - Suspicious Activity B2BC | B2BC             | true   |
      | VSAML-4707 | test_b2bc_aml_a_01 | 2nd Level Review | Transaction Review             | AML - Suspicious Activity B2BC | B2BC             | false  |

    @Visa_KnownIssue @VSAML-6065
    Examples:
      | Jira Id    | user               | fromStatus       | keyAction                      | typeSubType                    | organizationUnit | preReq |
      | VSAML-6012 | test_b2bc_aml_a_01 | 2nd Level Review | Activity Appears to be Unusual | AML - Suspicious Activity B2BC | B2BC             | false  |


  @Outline_RtmSingleNegativeB
  Scenario: VSAML-4092 Verify Alert Action Unlink should not be visible if Linked case is in closed status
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
    And I assert that Key Action "Unlink" is present on Alert Details Page
    And I validate on alert details - alert status is "Case Linked", assigned to is "B2BC AML Manager 01 Test", closed by is ""
    When I click on case name in alert details
    Then I assert that Case status is "Ready" on Case Details Page
    When I change opened case status to "Closed"
    Then I assert that first current linked alert has status "Linked Closed" on Case Details Page
    When I click on first current linked alert on case details page
    Then I assert that Key Action "Unlink" is not present on Alert Details Page
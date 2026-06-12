#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_WFA_SINGLE @Visa_RTM @Visa_RTM_Alert_SingleAction @Visa_Workflows @Visa_RTM_Alert_SingleAction_Negative
Feature: Verify negative scenarios for single action workflow for Retro TM alert

  Background:
    Given I open NetReveal Environment

  @Outline_RtmSingleNegativeA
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
      | Jira Id    | user               | fromStatus                      | keyAction          | typeSubType                    | organizationUnit | preReq |
      | VSAML-4106 | test_b2bc_aml_a_01 | 2nd Level Review                | RFI Raised         | AML - Suspicious Activity B2BC | B2BC             | true   |
      | VSAML-4707 | test_b2bc_aml_a_01 | 2nd Level Review                | Transaction Review | AML - Suspicious Activity B2BC | B2BC             | false  |
      | VSAML-4114 | test_b2bc_aml_a_01 | Chief Compliance Officer Review | SAR Required       | AML - Suspicious Activity B2BC | B2BC             | true  |
      | VSAML-4117 | test_b2bc_aml_a_01 | Chief Compliance Officer Review | SAR Not Required   | AML - Suspicious Activity B2BC | B2BC             | false  |

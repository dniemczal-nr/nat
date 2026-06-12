#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_WFA_SINGLE @Visa_RTM @Visa_RTM_Alert_SingleAction @Visa_Workflows
Feature: Verify single action workflow for Retro TM alert

  Background:
    Given I open NetReveal Environment

  @Outline_RtmSingleA
  Scenario Outline: Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | SM                 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I change "2" alerts from status "Ready" to status "<fromStatus>" if pre-requisite is "<preReq>" and logged in user "<user>"
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Select "2" non locked alerts with status "<fromStatus>" on All Alerts Page
    And I click appropriate Mass Action for "<organizationUnit>" and "<alertType>" on All Alerts
    And I enter Mass Action details "<keyAction>" "<reason>" and "<comment>" on All Alerts
    Then I validate workflow action completion message is displayed
    And I assert status, closed by, closed on, closing comment and assigned to on All Alerts Page after Mass Action for RTM
      | fieldName       | expectedValue |
      | Status          | <toStatus>    |
      | Closed By       | <closedBy>    |
      | Closing Comment | <comment>     |

    @Visa_KnownIssue @VSAML-5712
    Examples:
      | Jira Id    | user               | fromStatus                         | keyAction                      | toStatus | alertType                   | typeSubType                    | organizationUnit | preReq | reason                  | comment            | closedBy                 |
      | VSAML-4214 | test_b2bc_aml_m_01 | SAR Not Required                   | Closed Mass (SAR Not Required) | Closed   | B2BC Transaction Monitoring | AML - Suspicious Activity B2BC | B2BC             | true   | Closed – SAR not Filed  | Automation comment | B2BC AML Manager 01 Test |

    Examples:
      | Jira Id    | user               | fromStatus                         | keyAction                      | toStatus | alertType                   | typeSubType                    | organizationUnit | preReq | reason                  | comment            | closedBy                 |
      | VSAML-4211 | test_b2bc_aml_m_01 | Activity Appears to be Not Unusual | Closed Mass (Not Unusual)      | Closed   | B2BC Transaction Monitoring | AML - Suspicious Activity B2BC | B2BC             | true   | Closed – Not Suspicious | Automation comment | B2BC AML Manager 01 Test |
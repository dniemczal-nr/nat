#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_WFA_SINGLE @Visa_RTM @Visa_RTM_Alert_SingleAction @Visa_Workflows
Feature: Verify single action workflow for Retro TM alert

  Background:
    Given I open NetReveal Environment

  @Outline_RtmSingleA
  Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow with action "<keyAction>" from "<fromStatus>" to "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | SM                 |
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
      | Jira Id    | user               | fromStatus | keyAction        | toStatus    | isCommentMandatory | isReasonMandatory | isActionOnSavePresent | availableActions                                       | selectedActionOnSave | assignedTo               | closedBy | validateClosedOn | typeSubType                    | organizationUnit | risk | isCaseCreationReqd |
      | VSAML-4085 | test_b2bc_aml_a_01 | Ready      | Link to New Case | Case Linked | false              | false             | true                  | Go to case details, Get next alert, Stay on this alert | Stay on this alert   | B2BC AML Analyst 01 Test |          | false            | AML - Suspicious Activity B2BC | B2BC             | High | true               |

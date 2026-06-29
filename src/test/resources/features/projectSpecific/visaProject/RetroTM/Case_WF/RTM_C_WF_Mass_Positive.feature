#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_WFA_MASS @Visa_RTM @Visa_RTM_Case_MassAction @Visa_Workflows
Feature: Verify mass action case workflow for Retro TM

  Background:
    Given I open NetReveal Environment

  @Outline_RtmCaseMassA
  Scenario Outline: <Jira Id> Verify RTM case workflow mass action "Closed" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I create "2" manual cases for RTM
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <organizationUnit>            |
      | Risk              | High                          |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all cases created today
    When I change "2" cases from status "Ready" to status "<fromStatus>" when logged in user "<user>"
    And I filter case results by "Status" column with "<fromStatus>" value
    And I Select "2" non locked cases with status "<fromStatus>" on All Cases Page
    And I click on Closed mass action
    And I verify the mandate for comment is "<isCommentMandatory>" and reason is "<isReasonMandatory>"
    And I validate reason is not empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    And I assert status "<toStatus>" and assigned to "" on All Cases Page after Mass Action for RTM

    Examples:
      | Jira Id    | user               | fromStatus                         | toStatus | isCommentMandatory | isReasonMandatory | typeSubType                    | organizationUnit |
      | VSAML-4248 | test_b2bc_aml_m_01 | SAR Not Required                   | Closed   | true               | true              | AML - Suspicious Activity B2BC | B2BC             |
      | VSAML-4247 | test_b2bc_aml_m_01 | Activity Appears to be Not Unusual | Closed   | true               | true              | AML - Suspicious Activity B2BC | B2BC             |


  @Outline_RtmCaseMassB
  Scenario: VSAML-4245 Verify Retro Transaction Monitoring mass case creation to status "Ready"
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
    When I create a manual case for RTM if "true"
      | field             | value                          |
      | Case Name Prefix  | ManualCase                     |
      | Type/Sub-Type     | AML - Suspicious Activity B2BC |
      | Organization Unit | B2BC                           |
      | Risk              | Medium                         |
      | Case Reason       | Further Investigation on Case  |
    Then I validate workflow action completion message is displayed
    And I assert that Case status is "Ready" on Case Details Page
#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_RTM @Visa_WFA_MASS @Visa_RTM @Visa_RTM_Alert_MassAction @Visa_Workflows
Feature: Verify mass action workflow for Retro TM alert

  Background:
    Given I open NetReveal Environment

  @Outline_RtmMassA
  Scenario Outline: Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow mass action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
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
      | Jira Id    | user               | fromStatus       | keyAction                      | toStatus | alertType                   | typeSubType                    | organizationUnit | preReq | reason                 | comment            | closedBy                 |
      | VSAML-4214 | test_b2bc_aml_m_01 | SAR Not Required | Closed Mass (SAR Not Required) | Closed   | B2BC Transaction Monitoring | AML - Suspicious Activity B2BC | B2BC             | true   | Closed – SAR not Filed | Automation comment | B2BC AML Manager 01 Test |

    Examples:
      | Jira Id    | user               | fromStatus                         | keyAction                 | toStatus | alertType                   | typeSubType                    | organizationUnit | preReq | reason                  | comment            | closedBy                 |
      | VSAML-4211 | test_b2bc_aml_m_01 | Activity Appears to be Not Unusual | Closed Mass (Not Unusual) | Closed   | B2BC Transaction Monitoring | AML - Suspicious Activity B2BC | B2BC             | true   | Closed – Not Suspicious | Automation comment | B2BC AML Manager 01 Test |


  @Outline_RtmMassB
  Scenario Outline: Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow mass action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | SM                 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I change "2" alerts from status "Ready" to status "SAR Required" if pre-requisite is "<preReq>" and logged in user "<user>"
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Select "2" non locked alerts with status "<fromStatus>" on All Alerts Page
    And I click on 'Link to New Case' Mass Action
    And I select reason as "<reason>" if empty, fill the comment if mandatory and click on save button
    And I create a new RTM case with following data if "true" and save:
      | field             | value                         |
      | Case Name Prefix  | CaseWithAlerts                |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <organizationUnit>            |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert status, assigned to and closed by & closed on is empty on All Alerts Page after case linking mass action for RTM
      | fieldName   | expectedValue |
      | Status      | <toStatus>    |
      | Assigned To | <assignedTo>  |

    Examples:
      | Jira Id    | user               | fromStatus   | keyAction        | toStatus    | typeSubType                    | organizationUnit | preReq | reason                 | risk   | assignedTo               |
      | VSAML-4713 | test_b2bc_aml_a_01 | Ready        | Link to New Case | Case Linked | AML - Suspicious Activity B2BC | B2BC             | false  | Alert must be Reported | High   | B2BC AML Analyst 01 Test |
      | VSAML-4716 | test_b2bc_aml_m_01 | SAR Required | Link to New Case | Case Linked | AML - Suspicious Activity B2BC | B2BC             | true   | Alert must be Reported | Medium | B2BC AML Manager 01 Test |


  @Outline_RtmMassC
  Scenario Outline: Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow mass action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | SM                 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I change "2" alerts from status "Ready" to status "SAR Required" if pre-requisite is "<preReq>" and logged in user "<user>"
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Select "2" non locked alerts with status "<fromStatus>" on All Alerts Page
    And I click on 'Link to Existing Case' Mass Action
    And I select the first available case on Search Cases Page for org-unit "<organizationUnit>"
    And I select reason as "<reason>" if empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert status, assigned to and closed by & closed on is empty on All Alerts Page after case linking mass action for RTM
      | fieldName   | expectedValue |
      | Status      | <toStatus>    |
      | Assigned To | <assignedTo>  |

    Examples:
      | Jira Id    | user               | fromStatus   | keyAction             | toStatus    | typeSubType                    | organizationUnit | preReq | reason               | assignedTo               |
      | VSAML-4714 | test_b2bc_aml_a_01 | Ready        | Link to Existing Case | Case Linked | AML - Suspicious Activity B2BC | B2BC             | false  | Doubt Present        | B2BC AML Analyst 01 Test |
      | VSAML-4717 | test_b2bc_aml_m_01 | SAR Required | Link to Existing Case | Case Linked | AML - Suspicious Activity B2BC | B2BC             | true   | Regrouping of Alerts | B2BC AML Manager 01 Test |


  @Outline_RtmMassD
  Scenario Outline: Scenario Outline: <Jira Id> Verify Retro Transaction Monitoring alert workflow mass action "<keyAction>" from status "<fromStatus>" to status "<toStatus>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new RTM case with following data if "<isCaseCreationReqd>" and save:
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
      | Alert Source      | SM                 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I change "2" alerts from status "Ready" to status "SAR Required" if pre-requisite is "<preReq>" and logged in user "<user>"
    And I filter the results by "Status" column with "<fromStatus>" value
    And I Select "2" non locked alerts with status "<fromStatus>" on All Alerts Page
    And I click on 'Link to Current Case' Mass Action
    And I select reason as "<reason>" if empty, fill the comment if mandatory and click on save button
    Then I validate workflow action completion message is displayed
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert status, assigned to and closed by & closed on is empty on All Alerts Page after case linking mass action for RTM
      | fieldName   | expectedValue |
      | Status      | <toStatus>    |
      | Assigned To | <assignedTo>  |

    Examples:
      | Jira Id    | user               | fromStatus   | keyAction            | toStatus    | typeSubType                    | organizationUnit | preReq | reason               | assignedTo               | isCaseCreationReqd | risk   |
      | VSAML-4715 | test_b2bc_aml_a_01 | Ready        | Link to Current Case | Case Linked | AML - Suspicious Activity B2BC | B2BC             | false  | Doubt Present        | B2BC AML Analyst 01 Test | true               | Low    |
      | VSAML-4718 | test_b2bc_aml_m_01 | SAR Required | Link to Current Case | Case Linked | AML - Suspicious Activity B2BC | B2BC             | true   | Regrouping of Alerts | B2BC AML Manager 01 Test | true               | Medium |

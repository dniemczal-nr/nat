#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_13_WITHOUT_PERMISSION_BUSINESS_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Alert Status - Reopen KA - Workflow 13

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_13
  @AML_ALERT_WORKFLOW_ACTION_13_WITH_PERMISSION
  Scenario Outline: Checking if Alert status change after Reopen Key Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
    And I am searching for alerts in status "<status>" and assignment "<assignment>" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Reopen"
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Assigned"
    And I log out using browser

    Examples:
      | user        | status                  | assignment      |
      | admin       | To be Escalated to Case |                 |
      | admin       | Closed Non Suspicious   |                 |
      | aml_analyst | To be Escalated to Case | ISP AML Analyst |
      | aml_analyst | Closed Non Suspicious   | ISP AML Analyst |
      | aml_officer | To be Escalated to Case |                 |
      | aml_officer | Closed Non Suspicious   |                 |


  @AML_ALERT_WORKFLOW_ACTION_13
  @AML_ALERT_WORKFLOW_ACTION_13_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert status change after Reopen Key Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "<status>", and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that I am not able to select key action type: "Reopen" for Alert
    And I log out using browser

    Examples:
      | user                    | status                  |
      | quality_assurance       | To be Escalated to Case |
      | quality_assurance       | Closed Non Suspicious   |
      | quality_assurance_local | To be Escalated to Case |
      | quality_assurance_local | Closed Non Suspicious   |
      | aml_governance          | To be Escalated to Case |
      | aml_governance          | Closed Non Suspicious   |
      | aml_governance2         | To be Escalated to Case |
      | aml_governance2         | Closed Non Suspicious   |
      | group_delegate          | To be Escalated to Case |
      | group_delegate          | Closed Non Suspicious   |
      | reviewer                | To be Escalated to Case |
      | reviewer                | Closed Non Suspicious   |


  @AML_ALERT_WORKFLOW_ACTION_13
  @AML_ALERT_WORKFLOW_ACTION_13_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Reopen Key Action for user without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value |
      | Type/Sub-Type | AML   |
      | Alert Source  | SM    |
    And I am searching for all alerts in status "<status>" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier
    And I log out using browser

    Examples:
      | user                           | status                  |
      | relationship_manager           | To be Escalated to Case |
      | relationship_manager           | Closed Non Suspicious   |
      | assistant_relationship_manager | To be Escalated to Case |
      | assistant_relationship_manager | Closed Non Suspicious   |
      | general_manager                | To be Escalated to Case |
      | general_manager                | Closed Non Suspicious   |
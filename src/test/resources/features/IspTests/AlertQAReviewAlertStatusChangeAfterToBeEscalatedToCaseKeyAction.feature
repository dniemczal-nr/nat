#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_10_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3
@ignore

Feature: Alert - To be Escalated To Case KA - Workflow 10

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_10
    @AML_ALERT_WORKFLOW_ACTION_10_WITH_PERMISSION
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Mass Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action type: "To be Escalated to Case"
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "To be Escalated to Case"

    Examples:
      | user                    |
      | admin                   |
      | quality_assurance       |
      | quality_assurance_local |


  @AML_ALERT_WORKFLOW_ACTION_10
    @AML_ALERT_WORKFLOW_ACTION_10_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Mass Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that I am not able to select key action type: "To be Escalated to Case" for Alert

    Examples:
      | user            |
      | aml_analyst     |
      | aml_officer     |
      | aml_governance  |
      | aml_governance2 |
      | group_delegate  |
      | reviewer        |


  @AML_ALERT_WORKFLOW_ACTION_10
    @AML_ALERT_WORKFLOW_ACTION_10_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Mass Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
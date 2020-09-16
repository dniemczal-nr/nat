#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_17_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Alert Status - Link To Existing Case MA - Workflow 17

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_17
  @AML_ALERT_WORKFLOW_ACTION_17_WITH_PERMISSION
  Scenario Outline: Checking if Alert linked entities status change after Link to Existing Case Mass Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value        |
      | Type/Sub-Type | AML          |
      | Assigned to   | <assignment> |
    And I am searching for all alerts in status "To be Escalated to Case" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I link a Card to Alert on Alert Details Page
    And I am getting Card ID from related Card
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value        |
      | Type/Sub-Type | AML          |
      | Assigned to   | <assignment> |
    And I am searching for all alerts in status "To be Escalated to Case" on All Alerts Page
    And I select alert and choose icon link Alert to existing Case (Mass Action)
    And I am linking Alert to Existing Case
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that entities that are linked to the selected alert are also linked to the case
    When I am going back to current Alert
    Then I assert that Alert status is "Linked"
    And I log out using browser

    Examples:
      | user        | assignment      |
      | admin       |                 |
      | aml_analyst | ISP AML Analyst |
      | aml_officer |                 |


  @AML_ALERT_WORKFLOW_ACTION_17
  @AML_ALERT_WORKFLOW_ACTION_17_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert linked entities status change after Link to Existing Case Mass Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "To be Escalated to Case", and type "AML" on All Alerts Page
    Then I assert that I am not able to select icon type: "Link to Existing Case" for Mass Action Alerts on All Alerts Page
    And I log out using browser

    Examples:
      | user                           |
      | aml_governance                 |
      | aml_governance2                |
      | group_delegate                 |
      | reviewer                       |
      | quality_assurance              |
      | quality_assurance_local        |


  @AML_ALERT_WORKFLOW_ACTION_17
  @AML_ALERT_WORKFLOW_ACTION_17_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert linked entities status change after Link to Existing Case Mass Action for user without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML                       |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "To be Escalated to Case" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
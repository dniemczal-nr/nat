#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_08_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3
@ignore

Feature: Change Alert Status - Assign KA - Workflow 08

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_08
    @AML_ALERT_WORKFLOW_ACTION_08_WITH_PERMISSION
  Scenario Outline: Checking if Alert status change after Close Key Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Assigned", and type "AML - Suspicious Activity" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action type: "Assign"
    And I enter the comment on Action Comment Section on Alert Details Page
    And I select group "admin lastname" to whom the alert will be assigned
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Alert status is "Assigned"

    Examples:
      | user        |
      | admin       |
      | aml_officer |


  @AML_ALERT_WORKFLOW_ACTION_08
    @AML_ALERT_WORKFLOW_ACTION_08_WITH_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Close Key Action for user with permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | MANUAL                    |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action type: "Assign"
    And I enter the comment on Action Comment Section on Alert Details Page
    And I select group "admin lastname" to whom the alert will be assigned
    Then I assert that Alert status is "Assigned"

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_ALERT_WORKFLOW_ACTION_08
    @AML_ALERT_WORKFLOW_ACTION_08_WITHOUT_PERMISSION
  Scenario Outline: Checking if alert can update status after automatic cron action for users without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Assigned", and type "AML - Suspicious Activity" on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that I am not able to select key action type: "Assigned" for Alert

    Examples:
      | user                    |
      | aml_governance          |
      | aml_governance2         |
      | group_delegate          |
      | reviewer                |
      | aml_analyst             |
      | quality_assurance       |
      | quality_assurance_local |

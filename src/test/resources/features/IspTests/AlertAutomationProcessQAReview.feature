#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_24_WITHOUT_PERMISSION_BUSINESS_GROUP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Alert - Automation Cron Process - Workflow 24

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_24
  @AML_ALERT_WORKFLOW_ACTION_24_WITH_PERMISSION
  @ignore
  Scenario Outline: Checking if alert can update status after automatic cron action for users with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action type: "Close as Non Suspicious"
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Closed Non Suspicious"
    And I am getting Alert ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    Then I assert that Alert with correct ID is displayed on All Alert Page
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | MANUAL                    |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action type: "Close as Non Suspicious"
    Then I assert that warning with id "ISPEM-001" is displayed on Alert Details Page

    Examples:
      | user        |
      | admin       |
      | aml_officer |
      | aml_analyst |


  @AML_ALERT_WORKFLOW_ACTION_24
  @AML_ALERT_WORKFLOW_ACTION_24_WITHOUT_PERMISSION
  Scenario Outline: Checking if alert can update status after automatic cron action for users without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that I am not able to select key action type: "Close as Non Suspicious" for Alert

    Examples:
      | user                    |
      | aml_governance          |
      | aml_governance2         |
      | group_delegate          |
      | reviewer                |
      | quality_assurance       |
      | quality_assurance_local |


  @AML_ALERT_WORKFLOW_ACTION_24
  @AML_ALERT_WORKFLOW_ACTION_24_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if alert can update status after automatic cron action for users without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    Then I assert that I can not go to Alert Details Page by clicking Alert Identifier

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
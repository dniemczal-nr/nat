#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_07_WITH_PERMISSION_ACCESSED_FROM_OPEN_AML_ALERT" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Alert Status - Assign MA - Workflow 07

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_07
    @AML_ALERT_WORKFLOW_ACTION_07_WITH_PERMISSION_ACCESSED_FROM_OPEN_AML_ALERT
  Scenario Outline: Checking if Alert status change after Assign Mass Action for user with permissions accessed from Open AML Alerts
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | MANUAL                    |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I open AML Alerts Tab on Alert Details Page
    And I select second alert and choose icon Assign (Mass Action) in Open AML Alerts Tab
    And I select group "admin lastname" to whom the alert will be assigned
    And I enter the comment on Action Comment Section on Alert Details Page
    And I select the first available alert in Open AML Alert Tab
    Then I assert that Alert is assigned to "admin lastname"

    Examples:
      | user  |
      | admin |


  @AML_ALERT_WORKFLOW_ACTION_07
    @AML_ALERT_WORKFLOW_ACTION_07_WITH_PERMISSION_ACCESSED_FROM_ALL_ALERT
  Scenario Outline: Checking if Alert status change after Assign Mass Action for user with permissions accessed from All Alerts
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | MANUAL                    |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select first alert and choose icon Assign (Mass Action) on All Alerts Page
    And I select group "admin lastname" to whom the alert will be assigned
    And I enter the comment on Action Comment Section on Alert Details Page
    And I select the first available alert on All Alerts Page
    Then I assert that Alert is assigned to "admin lastname"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select first alert and choose icon Assign (Mass Action) on All Alerts Page
    And I select group "admin lastname" to whom the alert will be assigned
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that first Alert is assigned to user "admin lastname" on All Alerts Page

    Examples:
      | user        |
      | aml_officer |


  @AML_ALERT_WORKFLOW_ACTION_07
    @AML_ALERT_WORKFLOW_ACTION_07_WITH_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert status change after Assign Mass Action for user with permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | MANUAL                    |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select first alert and choose icon Assign (Mass Action) on All Alerts Page
    And I select group "admin lastname" to whom the alert will be assigned
    And I enter the comment on Action Comment Section on Alert Details Page
    And I select the first available alert on All Alerts Page
    Then I assert that Alert is assigned to "admin lastname"
    Then I assert that Alert status is "Assigned"

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_ALERT_WORKFLOW_ACTION_07
    @AML_ALERT_WORKFLOW_ACTION_07_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert status change after Assign Mass Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Assigned", and type "AML - Suspicious Activity" on All Alerts Page
    Then I assert that I am not able to select icon type: "Assign" for Mass Action Alerts on All Alerts Page

    Examples:
      | user                    |
      | aml_governance          |
      | aml_governance2         |
      | group_delegate          |
      | reviewer                |
      | aml_analyst             |
      | quality_assurance       |
      | quality_assurance_local |
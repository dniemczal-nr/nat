#mvn clean verify -Dcucumber.filter.tags="@PRO_126_CDDSupervisor_Assigntome_actions_allalertstatuses" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_126_CDDSupervisor_Assigntome_actions_allalertstatuses
@BHFSGEP-3571
@screenshot

Feature: Project Specific - 126 - CDD Supervisor 'Assign to me' actions can be performed on all alert statuses

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Supervisor 'Assign to me' actions can be performed on all alert statuses
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertId"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"

    Examples:
      | user               | id | performed by       | search             |
      | test-cddsupervisor | c% | test cddsupervisor | test cddsupervisor |

#mvn clean verify -Dcucumber.filter.tags="@PRO_155_CDDworkflow_RecommendtoReject_CloseReject_Permissions"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_155_CDDworkflow_RecommendtoReject_CloseReject_Permissions
@BHFSGEP-4950
@screenshot

Feature: Project Specific - 155 - QC CDD workflow - "Recommend to Reject" and "Close Reject" permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC CDD workflow - "Recommend to Reject" and "Close Reject" permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "<key actions>"
    And I do not see link with text: "Close Reject"
    And I do not see link with text: "Recommend to Reject"

    Examples:
      | user         | id    | performed by       | status              | key actions                      |
#      | cdd-test-l1  | CDDR% | test cddsupervisor | Under Investigation | Under Investigation: Key Actions |
#      | cdd-test-l1  | CDDR% | test cddsupervisor | Recommend to Reject | Recommend to Reject: Key Actions |
#      | cdd-test-l2  | CDDR% | test cddsupervisor | Under Investigation | Under Investigation: Key Actions |
#      | cdd-test-l2  | CDDR% | test cddsupervisor | Recommend to Reject | Recommend to Reject: Key Actions |
      | cdd-test2-l3 | CDDR% | test cddsupervisor | Under Investigation | Under Investigation: Key Actions |
      | cdd-test2-l3 | CDDR% | test cddsupervisor | Recommend to Reject | Recommend to Reject: Key Actions |
#      | cdd-test1    | CDDR% | test cddsupervisor | Under Investigation | Under Investigation: Key Actions |
#      | cdd-test1    | CDDR% | test cddsupervisor | Recommend to Reject | Recommend to Reject: Key Actions |
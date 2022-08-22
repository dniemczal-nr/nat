#mvn clean verify -Dcucumber.filter.tags="@PRO_156_CDDworkflow_RecommendtoReject_CloseReject_Permissions" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_156_CDDworkflow_RecommendtoReject_CloseReject_Permissions
@BHFSGEP-4950
@screenshot

Feature: Project Specific - 156 - QC CDD workflow - "Recommend to Reject" and "Close Reject" permissions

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
    And I see link with text: "<status action>"
    When I click element by text: "<status action>"
    And I enter value: "test" to text field with ValueName: "COMMENT"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"

    Examples:
      | user         | id    | status action       | status              | key actions                      |
      | cdd-test3-l5 | CDDR% | Close Reject        | Recommend to Reject | Recommend to Reject: Key Actions |
      | cdd-test3-l5 | CDDR% | Recommend to Reject | Under Investigation | Under Investigation: Key Actions |

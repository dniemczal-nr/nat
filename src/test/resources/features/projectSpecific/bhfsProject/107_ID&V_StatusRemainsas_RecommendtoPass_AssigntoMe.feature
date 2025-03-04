#mvn clean verify -Dcucumber.filter.tags="@PRO_107_ID&V_StatusRemainsas_RecommendtoPass_AssigntoMe"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_107_ID&V_StatusRemainsas_RecommendtoPass_AssigntoMe
@BHFSGEP-3236
@screenshot

Feature: Project Specific - 107 - ID&V Workflows: Status Remains as 'Recommend to Pass' via Assign to Me (Single Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status Remains as 'Recommend to Pass' via Assign to Me (Single Action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend to Pass" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I do not see button with label: "Assign to Me"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Recommend to Pass: Key Actions"
    And I see value: "Assign To Me" in field: "textbutton left" in section name: "Recommend to Pass: Key Actions"
    When I click element by id: "back"
    And I select assign to "Assign to me" whom the alert will be assigned to from table
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Assign To Me" in: " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in: " PERFORMED_BY"
    And I see text: "Recommend to Pass" in: " TO_STATUS_RESOURCE_KEY"

    Examples:
      | user               | id      | performed by       |
      | test-cddsupervisor | CDDIDV% | test cddsupervisor |

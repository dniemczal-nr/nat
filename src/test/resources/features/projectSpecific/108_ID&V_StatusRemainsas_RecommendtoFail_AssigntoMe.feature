#mvn clean verify -Dcucumber.filter.tags="@PRO_108_ID&V_StatusRemainsas_RecommendtoFail_AssigntoMe" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_108_ID&V_StatusRemainsas_RecommendtoFail_AssigntoMe
@BHFSGEP-3237
@screenshot

Feature: Project Specific - 108 - ID&V Workflows: Status Remains as 'Recommend to Fail' via Assign to Me (Single Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status Remains as 'Recommend to Pass' via Assign to Me (Single Action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertId"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend to Fail" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I do not see button with label: "Assign to Me"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Recommend to Fail: Key Actions"
    And I see value: "Assign To Me" in field: "textbutton left" in section name: "Recommend to Fail: Key Actions"
    And I click element by id: "back"
    When I select assign to "Assign to me" whom the alert will be assigned to from table
    Then I see notification text: "Workflow action completed" in : "ab-notification success"
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "Assign To Me" in : " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in : " PERFORMED_BY"
    And I see text: "Recommend to Fail" in : " TO_STATUS_RESOURCE_KEY"

    Examples:
      | user                 | id | performed by       |
      | test-cddsupervisor   |    | test cddsupervisor |
      | test-cddinvestigator |    |                    |

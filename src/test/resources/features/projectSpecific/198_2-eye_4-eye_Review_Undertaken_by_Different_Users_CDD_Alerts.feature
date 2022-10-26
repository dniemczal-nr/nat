#mvn clean verify -Dcucumber.filter.tags="@PRO_198_2-eye_4-eye_Review_Undertaken_by_Different_Users_CDD_Alerts" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_198_2-eye_4-eye_Review_Undertaken_by_Different_Users_CDD_Alerts
@BHFSGEP-5834
@screenshot

Feature: Project Specific - 198 - 2-eye and 4-eye review must be undertaken by different users - CDD alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 2-eye and 4-eye review must be undertaken by different users - CDD alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    And I click element by id: "back"
    And I click element by id: "<key actions>"
    And I enter value: "<comment>" to text field with Id: "CDD_ReasonAndCommentEdit_GNA__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user               | id | status id           | key actions                 | comment     |
      | test-cddsupervisor |    | Recommend to Accept | CDD__uCloseAcceptFromAccept | CloseAccept |
      | test-cddsupervisor |    | Recommend to Reject | CDD__uCloseAcceptFromReject | Close       |

#mvn clean verify -Dcucumber.filter.tags="@PRO_195_2-eye_4-eye_Review_Undertaken_by_Different_Users_IDV_Alerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

@All
@NetRevealGenericPermissionsCdd
@PRO_195_2-eye_4-eye_Review_Undertaken_by_Different_Users_IDV_Alerts
@BHFSGEP-5835
@screenshot

Feature: Project Specific - 195 - 2-eye and 4-eye review must be undertaken by different users - IDV alerts

  Background:
    Given I open NetReveal Environment

  @NetRevealGenericPermissions
  Scenario Outline: 2-eye and 4-eye review must be undertaken by different users - IDV alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "<performed by>" in: " PERFORMED_BY"
    When I click element by id: "back"
    And I click element by id: "<key actions>"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"

    Examples:
      | user  | id | status id         | performed by | key actions                            |
      | admin |    | Recommend to Fail | System User  | BHFSIDV__uCloseFailFromRecommendToFail |
  
  Scenario Outline: 2-eye and 4-eye review must be undertaken by different users - IDV alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "<performed by>" in: " PERFORMED_BY"
    When I click element by id: "back"
    And I click element by id: "<key actions>"
    And I click element by text: "Save"
    Then I see notification text: "You cannot perform this action" in: "ab-notification warning"

    Examples:
      | user  | id | status id         | performed by | key actions                            |
      | admin |    | Recommend to Pass | System User  | BHFSIDV__uClosePassFromRecommendToPass |
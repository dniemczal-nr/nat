#mvn clean verify -Dcucumber.filter.tags="@PRO_196_2-eye_4-eye_Review_Undertaken_by_Different_Users_IDV_Alerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_196_2-eye_4-eye_Review_Undertaken_by_Different_Users_IDV_Alerts
@BHFSGEP-5835
@screenshot

Feature: Project Specific - 196 - 2-eye and 4-eye review must be undertaken by different users - IDV alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 2-eye and 4-eye review must be undertaken by different users - IDV alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "<performed by>" in: " PERFORMED_BY"
    When I click element by id: "back"
    And I click element by id: "<key actions>"
    And I enter value: "<comment>" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user               | id | status id         | performed by | key actions                            | comment   |
      | test-cddsupervisor |    | Recommend to Pass | System User  | BHFSIDV__uClosePassFromRecommendToPass | ClosePass |
      | test-cddsupervisor |    | Recommend to Fail | System User  | BHFSIDV__uCloseFailFromRecommendToFail | CloseFail |

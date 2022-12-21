#mvn clean verify -Dcucumber.filter.tags="@PRO_114_ID&V_Statuschangefrom_RecommendtoFailto_Closed_ClosedFail" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_114_ID&V_Statuschangefrom_RecommendtoFailto_Closed_ClosedFail
@BHFSGEP-3246
@screenshot

Feature: Project Specific - 114 - ID&V Workflows: Status change from Recommend to Fail to Closed - IDV Review Failed via 'Closed Fail' Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from Recommend to Fail to Closed - IDV Review Failed via 'Closed Fail' Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend to Fail" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "2" seconds
    And I clear field with title: "Age in days From"
    And I enter value: "0" to text field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I enter value: "15" to text field with title: "Age in days To"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Recommend to Fail: Key Actions"
    And I see value: "Close Fail" in field: "textbutton left" in section name: "Recommend to Fail: Key Actions"
    When I click element by id: "BHFSIDV__uCloseFailFromRecommendToFail"
    And I select value: "Fail-customer to resubmit ID&V" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-customer to resubmit POA" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-customer to resubmit bank verification" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-disqualifying applicant from on-boarding" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-further information required" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-customer to resubmit ID&V" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Close Fail" in: " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in : " PERFORMED_BY"
    And I see text: "Recommend to Fail" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Fail-customer to resubmit ID&V" in: " TO_STATUS_RESOURCE_KEY"

    Examples:
      | user               | id | performed by       |
      | test-cddsupervisor |    | test cddsupervisor |

#mvn clean verify -Dcucumber.filter.tags="@PRO_116_ID&V_Statusremains_same_after_Assign"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_116_ID&V_Statusremains_same_after_Assign
@BHFSGEP-3239
@screenshot

Feature: Project Specific - 116 - ID&V Workflows: Status remains same after 'Assign' (Single Action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status remains same after 'Assign'
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<value>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "<text>"
    And I see value: "Assign" in field: "textbutton left" in section name: "<text>"
    When I click element by id: "<assignid>"
    And I enter value: "test cddinvestigator" to text field with Id: "EIM_searchEIMUser__EIM_searchEIMUser_userName"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I select value: "Alert Ready For Treatment" from dropdown list with name: "REASON_CODE"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I select value: "Reassign in Absence" from dropdown list with name: "REASON_CODE"
    And I select value: "Alert Ready For Treatment" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Assign" in: " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in: " PERFORMED_BY"
    And I see text: "<value>" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Alert Ready For Treatment" in: " REASON_RESOURCE_KEY"

    Examples:
      | user               | id | performed by       | value                     | text                                   | assignid                           |
#      | test-cddsupervisor |    | test cddsupervisor | Recommend to Pass         | Recommend to Pass: Key Actions         | BHFSIDV_Assign(RecommendToPass)    |
#      | test-cddsupervisor |    | test cddsupervisor | Recommend to Fail         | Recommend to Fail: Key Actions         | BHFSIDV_Assign(RecommendToFail)    |
      | test-cddsupervisor |    | test cddsupervisor | Under Investigation (IDV) | Under Investigation (IDV): Key Actions | BHFSIDV_Assign(UnderInvestigation) |
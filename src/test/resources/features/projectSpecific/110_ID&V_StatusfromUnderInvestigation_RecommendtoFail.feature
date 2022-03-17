#mvn clean verify -Dcucumber.filter.tags="@PRO_110_ID&V_StatusfromUnderInvestigation_RecommendtoFail" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_110_ID&V_StatusfromUnderInvestigation_RecommendtoFail
@BHFSGEP-3242
@screenshot

Feature: Project Specific - 109 - ID&V Workflows: Status change from Under Investigation to Recommend to Fail via 'Recommend to Fail' Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Status change from Under Investigation to Recommend to Fail via 'Recommend to Fail' Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertId"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Under Investigation: Key Actions"
    And I see value: "Recommend to Fail" in field: "textbutton left" in section name: "Under Investigation: Key Actions"
    And I click element by id: "BHFSIDV__uRecommendToFail_spanicon"
    And I select value: "Fail-customer to resubmit ID&V" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-customer to resubmit POA" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-customer to resubmit bank verification" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-disqualifying applicant from on-boarding" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-further information required" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in : "ab-notification error"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in : "ab-notification success"
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "Recommend to Fail" in : " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in : " PERFORMED_BY"
    And I see text: "Under Investigation" in : " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Recommend to Fail" in : " TO_STATUS_RESOURCE_KEY"

    Examples:
      | user                 | id | performed by       |
      | test-cddsupervisor   |    | test cddsupervisor |
      | test-cddinvestigator |    |                    |

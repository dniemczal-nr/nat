#mvn clean verify -Dcucumber.filter.tags="@PRO_244_New_QA_Flag_Field_Populated_Alert_Moves_Into_AlertQA_Status" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_244_New_QA_Flag_Field_Populated_Alert_Moves_Into_AlertQA_Status
@BHFSGEP-6704
@screenshot

Feature: Project Specific - 244 - New QA flag field to be populated when an alert moves into the 'Alert QA' status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: New QA flag field to be populated when an alert moves into the 'Alert QA' status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "<doamain id>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    #And I select option value: "1091" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "Alert QA: Key Actions"
    And I see text: "Close" in: "Alert QA: Key Actions"
    When I click element by id: "BHFSCDD_CloseFromQAReview"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    Then I see link with text: "Closed - Accepted: Key Actions"
    And I see value: "QA Review" in field: "textbutton left" in section name: "Closed - Accepted: Key Actions"
    When I click element by id: "BHFSCDD_QAReviewFromAccepted"
    Then I see notification text: "This action has already been performed for this alert, you cannot perform this action again" in: "ab-notification warning"

    Examples:
      | user               | id | doamain id                | status id |
      | test-cddsupervisor |    | CDD - ODD                 | Alert QA  |
      | test-cddsupervisor |    | CDD - Customer Acceptance | Alert QA  |
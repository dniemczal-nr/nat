#mvn clean verify -Dcucumber.filter.tags="@PRO_244_New_QA_Flag_Field_Populated_Alert_Moves_Into_AlertQA_Status"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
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
    And I select today date for field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I am searching for alerts with id "<id>" and type "<doamain id>" in status "<status id>" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "Alert QA: Key Actions"
    And I see text: "Close" in: "Alert QA: Key Actions"
    When I click element by id: "BHFSCDD_CloseFromQAReview"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Closed - Accepted: Key Actions"
    And I see value: "QA Review" in field: "textbutton left" in section name: "Closed - Accepted: Key Actions"
    When I click element by id: "BHFSCDD_QAReviewFromAccepted"
    Then I see notification text: "This action has already been performed for this alert, you cannot perform this action again" in: "ab-notification warning"

    Examples:
      | user               | id         | doamain id                | status id |
      | test-cddsupervisor | A%         | CDD - ODD                 | Alert QA  |
      | test-cddsupervisor | CDDRT2022% | CDD - Customer Acceptance | Alert QA  |
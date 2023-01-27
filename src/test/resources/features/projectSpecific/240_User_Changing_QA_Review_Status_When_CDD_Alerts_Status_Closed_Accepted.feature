#mvn clean verify -Dcucumber.filter.tags="@PRO_240_User_Changing_QA_Review_Status_When_CDD_Alerts_Status_Closed_Accepted" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_240_User_Changing_QA_Review_Status_When_CDD_Alerts_Status_Closed_Accepted
@BHFSGEP-6690
@screenshot

Feature: Project Specific - 240 - User is changing the QA review status when CDD alerts status is in closed accepted.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: User is changing the QA review status when CDD alerts status is in closed accepted.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    #And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I select option value: "1090" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "Closed - Accepted: Key Actions"
    And I see value: "QA Review" in field: "textbutton left" in section name: "Closed - Accepted: Key Actions"
    When I click element by id: "BHFSCDD_QAReviewFromAccepted"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Alert QA: Key Actions"
    And I see text: "Close" in: "Alert QA: Key Actions"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "QA Review" in: " ACTION_RESOURCE_KEY"
    And I see text: "<user>" in: " PERFORMED_BY"
    And I see text: "Closed - Accepted" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Alert QA" in: " TO_STATUS_RESOURCE_KEY"
    When I click element by id: "back"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "Alert QA: Key Actions"
    And I see text: "Close" in: "Alert QA: Key Actions"
    When I click element by id: "BHFSCDD_CloseFromQAReview"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user               | id     | status id         | status   |
      | test-cddsupervisor | CDDRT% | Closed - Accepted | Alert QA |


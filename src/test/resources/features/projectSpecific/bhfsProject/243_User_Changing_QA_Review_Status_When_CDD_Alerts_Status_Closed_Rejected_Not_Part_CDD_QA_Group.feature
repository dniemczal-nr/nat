#mvn clean verify -Dcucumber.filter.tags="@PRO_243_User_Changing_QA_Review_Status_When_CDD_Alerts_Status_Closed_Rejected_Not_Part_CDD_QA_Group"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_243_User_Changing_QA_Review_Status_When_CDD_Alerts_Status_Closed_Rejected_Not_Part_CDD_QA_Group
@BHFSGEP-6711
@screenshot

Feature: Project Specific - 243 - User is changing the QA review status when CDD alerts status is in closed rejected and user is not a part of CDD QA group.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: User is changing the QA review status when CDD alerts status is in closed rejected and user is not a part of CDD QA group.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    #And I select option value: "1091" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "Closed - Rejected: Key Actions"
    And I do not see value: "QA Review" in field: "Closed - Rejected: Key Actions"
    When I click element by id: "back"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "Alert QA: Key Actions"
    And I do not see value: "Close" in field: "Alert QA: Key Actions"

    Examples:
      | user      | id     | status id         | status   |
      | test-cddb | CDDRT% | Closed - Rejected | Alert QA |
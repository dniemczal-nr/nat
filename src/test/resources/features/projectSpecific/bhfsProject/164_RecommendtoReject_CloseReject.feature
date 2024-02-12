#mvn clean verify -Dcucumber.filter.tags="@PRO_164_RecommendtoReject_CloseReject"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_164_RecommendtoReject_CloseReject
@BHFSGEP-5488
@BHFSGEP-5486
@screenshot

Feature: Project Specific - 164 - Recommend to Reject and Close Reject test

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Recommend to Reject and Close Reject test
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "<key actions>"
    And I see link with text: "<status action>"
    When I click element by text: "<status action>"
    Then I see notification text: "Cannot perform this action" in: "ab-notification warning"

    Examples:
      | user         | id    | status action | status              | key actions                      |
      | cdd-test3-l5 | CDDR% | Close Reject  | Recommend to Reject | Recommend to Reject: Key Actions |
      | cdd-test3-l5 | CDDR% | Close Accept  | Recommend to Accept | Recommend to Accept: Key Actions |


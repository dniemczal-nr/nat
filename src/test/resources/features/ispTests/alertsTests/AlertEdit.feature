#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_03_WITHOUT_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Edit an Alert - Workflow 03

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_03
  @AML_ALERT_WORKFLOW_ACTION_03_WITH_PERMISSION
  Scenario Outline: Check if specified user is allowed to Edit an alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field        | value        |
      | Alert Source | MANUAL       |
      | Assigned to  | <assignment> |
    And I am searching default alerts
    And I select the first not locked alert on All Alerts Page
    And I am updating description area with text on Alert Details Page
    Then I assert that description area contains text entered during the edition on Alert Details Page
    And I log out using browser

    Examples:
      | user        | assignment      |
      | admin       |                 |
      | aml_analyst | ISP AML Analyst |
      | aml_officer |                 |

  @AML_ALERT_WORKFLOW_ACTION_03
  @AML_ALERT_WORKFLOW_ACTION_03_WITHOUT_PERMISSION
  Scenario Outline: Check if specified user is not allowed to Edit an alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field        | value  |
      | Alert Source | MANUAL |
    And I am searching default alerts
    And I select the first not locked alert on All Alerts Page
    Then I assert that I can not Update Alert on Alert Details Page
    And I log out using browser

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
      | aml_governance                 |
      | reviewer                       |
      | aml_governance2                |
      | group_delegate                 |
      | quality_assurance              |
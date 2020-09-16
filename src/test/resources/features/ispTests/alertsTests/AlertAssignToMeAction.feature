#mvn clean verify -Dtags="@AML_ALERT_WORKFLOW_ACTION_04" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Alert Status - Assign to Me - Workflow 04

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_04
  @AML_ALERT_WORKFLOW_ACTION_04_WITH_PERMISSION
  Scenario Outline: Check if specified user is allowed to Assign an alert to himself on All Alerts screen for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "New" on All Alerts Page
    And I assign one of alerts to me on All Alerts screen
    And I see successfully created or assigned Manual Alert with alert ID, status: "Assigned" and description on Manual Alert Details screen
    And I log out using browser

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |

  @AML_ALERT_WORKFLOW_ACTION_04
  @AML_ALERT_WORKFLOW_ACTION_04_WITHOUT_PERMISSION
  Scenario Outline: Check if specified user is not allowed to Assign an alert to himself on All Alerts screen for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts in status "New" on All Alerts Page
    And I am not able to assign one of alerts to me on All Alerts screen
    And I am on Main Menu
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

#Alert WF5 - Assign to me(Mass Action) - accessed from Open AML Alerts Section in the Alert Details
#Alert WF6(Assign from the ‘Related Cases’ button) Add BATCH or DMLs that will prepare proper data before test.
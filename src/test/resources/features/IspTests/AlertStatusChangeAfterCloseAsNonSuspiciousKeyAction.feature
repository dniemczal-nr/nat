#mvn clean verify -Dtags="@CheckAlertStatusChangeAfterCloseAsNonSuspiciousKeyActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_11
    @CheckAlertStatusChangeAfterCloseAsNonSuspiciousKeyActionFoUserWithPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Mass Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "<status>" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action type: "Close as Non Suspicious"
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Closed Non Suspicious"

    Examples:
      | user        | status   |
      | admin       | New      |
      | admin       | Assigned |
      | aml_analyst | New      |
      | aml_analyst | Assigned |
      | aml_officer | New      |
      | aml_officer | Assigned |


  @AML_ALERT_WORKFLOW_ACTION_11
    @CheckAlertStatusChangeAfterCloseAsNonSuspiciousKeyActionFoUserWithoutPermissionManualAlerts
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Mass Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | MANUAL                    |
    And I am searching for all alerts in status "Assigned" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action type: "Close as Non Suspicious"
    Then I assert that warning is displayed and Alert status is still "Assigned"

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |


  @AML_ALERT_WORKFLOW_ACTION_11
    @CheckAlertStatusChangeAfterCloseAsNonSuspiciousKeyActionFoUserWithoutPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all AML Suspicious Activity alerts in status "Assigned" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I am on Alert Details Page
    Then I assert that I am not able to select key action type: "Close as Non Suspicious" for Alert

    Examples:
      | user                           |
      | aml_governance                 |
      | aml_governance2                |
      | group_delegate                 |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
      | reviewer                       |
      | quality_assurance              |
      | quality_assurance_local        |
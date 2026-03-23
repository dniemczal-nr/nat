#mvn clean verify -Dcucumber.filter.tags="@331_Check_if_exlusion_list_is_not_visible_alert"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@331_Check_if_exlusion_list_is_not_visible_alert
@BHFS-2077
@Negative
@screenshot

Feature: Project Specific - 331 - Verifying Reasons when Assigning WML Alerts

  Background:
    Given I open NetReveal Environment

  @BHFS-4277
  Scenario Outline: Verifying dropdown Reasons when Assigning WML Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I enter value: "Sanctions" to check reason field
    And I select value: "Awaiting Information (WLM)" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I am getting Alert ID from first Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click button with label: "Outcome"
    And I click on check box with id: "allboxId_WLMBHFS_SimplyOutcomeAndReasonforPEP"
    And I click button with label: "Mass Outcome For Selected Matches"
    And I click element by id: "WLM_MultipleOutcomeActionSimplyWLM_SaveMassActionOutcomeSimply10"
    And I click button with label: "<performAction>"
    And I do not see option value: "Match Disproved and Excluded" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field: "COMMENT"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "<performAction>" in: "ACTION_RESOURCE_KEY"

    Examples:
      | user                 | performAction |
      | test-wlmsupervisor   | Disprove        |
      | test-wlminvestigator | Referred        |
      | test-wlminvestigator | Reopened  (WLM) |

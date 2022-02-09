#mvn clean verify -Dcucumber.filter.tags="@SOG_003_WFDisabledLinkingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_003_WFDisabledLinkingCase
@screenshot

Feature: Sogecap Specific - 003 - Workflow Action Disable action of Linking to the Case - Verify if action Linking to the Case has been correctly disabled in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Workflow Action Alert Statuses
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    And I am searching for all alerts with type "AML - Suspicious Activity" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I do not see button with label: "Link to New Case"
    And I do not see button with label: "Link to Current Case"
    And I do not see button with label: "Link to Existing Case"

    Examples:
      | user              |
      | test_analyste_lab |
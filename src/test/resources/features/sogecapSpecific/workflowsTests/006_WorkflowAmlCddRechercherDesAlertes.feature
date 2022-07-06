#mvn clean verify -Dcucumber.filter.tags="@SOG_004_WFClotureeDS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_006_WFAmlCddSearch
@screenshot

Feature: Sogecap Specific - 006 - Workflow Action Aml Cdd Search for alerts - Search criteria are not compliant

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML CDD Alert Workflow Search for alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    When I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I click element by id: "Search"
    Then I do not see any value: "Closed" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Closed declared" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Closed prosecutor letter" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Closed under surveillance" in column name: "Status" in section: "Matching Alerts"
    When I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    And I click element by id: "Search"
    Then I do not see any value: "New" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Under investigation" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Linked" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Assigned" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "In hibernation" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Referred" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Recommend to refuse" in column name: "Status" in section: "Matching Alerts"
    And I do not see any value: "Recommend to accept" in column name: "Status" in section: "Matching Alerts"

    Examples:
      | user              |
      | test_analyste_lab |
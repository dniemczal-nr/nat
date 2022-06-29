#mvn clean verify -Dcucumber.filter.tags="@SOG_010_WFCustomerRisque" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_011_WFAlertSource
@screenshot

Feature: Sogecap Specific - 011 - Workflow Screen All Alerts - Alert Source proper values

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Workflow Screen All Alerts - Alert Source proper values
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    Then I see value: "EXTERNAL" in field: "EIM_AlertsSearch__SOURCE_SYSTEM"
    And I see value: "MANUAL" in field: "EIM_AlertsSearch__SOURCE_SYSTEM"
    And I see value: "SM" in field: "EIM_AlertsSearch__SOURCE_SYSTEM"

    Examples:
      | user              |
      | test_analyste_lab |
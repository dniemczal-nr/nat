#mvn clean verify -Dcucumber.filter.tags="@SOG_004_WFClotureeDS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_004_WFAmlCddExamen
@screenshot

Feature: Sogecap Specific - 005 - Workflow Action Aml Cdd Reason - Closure of a manual alert Verification of Enhanced due diligence

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML CDD Alert Workflow Enhanced due diligence
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    Then I see value: "Enhanced due diligence" in text field: "EIM_AlertsSearch__ENHANCED_DUE_DILIGENCE_FLAG"
    When I am searching for all alerts in status "Under investigation" and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Under investigation" on Alert Details Page
    When I click on tab with label: "Alert Management"
    Then I see text: "Enhanced due diligence" in section: "section2854"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alert"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    Then I see text: "Enhanced due diligence" in section: "section2227"
    When I am searching for all alerts in status "Under investigation" and type "CDD" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Under investigation" on Alert Details Page
    When I click on tab with label: "Alert Management"
    Then I see text: "Enhanced due diligence" in section: "section2896"


    Examples:
      | user              |
      | test_analyste_lab |
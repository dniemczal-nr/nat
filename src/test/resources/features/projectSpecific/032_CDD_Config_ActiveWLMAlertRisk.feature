#mvn clean verify -Dcucumber.filter.tags="@PRO_032_CDD_Config_ActiveWLMAlertRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_032_CDD_Config_ActiveWLMAlertRisk
@BHFSGEP-895
@screenshot

Feature: Project Specific - 032 - CDD Config Verification ActiveWLMAlert Risk - Verify scenario configuration for ActiveWLMAlert Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification ActiveWLMAlert Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Active WLM Alert"
    Then I see value: "All" in field: "CodeMirror-code"
    When I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: "There is an active WLM alert associated with the customer" in field: "CodeMirror-code"
    And I see value: "(ActiveWLMAlertRisk contains a row where (CODE " in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
#mvn clean verify -Dcucumber.filter.tags="@PRO_171_CDD_Config_ActiveAMLAlertRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_171_CDD_Config_ActiveAMLAlertRisk
@BHFSGEP-1259
@screenshot

Feature: Project Specific - 171 - CDD_Config_Verification - Active AML Alert Risk

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify the scenario configuration for ActiveAMLAlertRisk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Active AML Alert"
    Then I see value: "All" in field: "CodeMirror-code"
    When I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: ".ActiveAMLAlert" in field: "CodeMirror-code"
    And I see value: "NOT" in field: "CodeMirror-code"
    And I see value: "(ActiveAMLAlertRisk contains a row where (CODE " in field: "CodeMirror-code"
    And I see value: " ActiveAMLAlertRisk" in field: "CodeMirror-code"
    And I see value: ".OrganisationUnit" in field: "CodeMirror-code"

    Examples:
      | user  |
      | admin |
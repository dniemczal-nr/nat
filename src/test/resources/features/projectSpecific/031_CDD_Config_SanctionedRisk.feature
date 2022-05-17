#mvn clean verify -Dcucumber.filter.tags="@PRO_031_CDD_Config_SanctionedRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_031_CDD_Config_SanctionedRisk
@BHFSGEP-890
@screenshot

Feature: Project Specific - 031 - CDD Config Verification Sanctioned Risk - Verify scenario configuration for Sanctioned Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification Sanctioned Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Sanctioned Risk"
    Then I see value: "All" in field: "CodeMirror-code"
    And I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: " SanctionedRisk" in field: "CodeMirror-code"
    Then I see value: "(SanctionedRisk contains a row where (CODE " in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
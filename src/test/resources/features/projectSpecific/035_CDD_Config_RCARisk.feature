#mvn clean verify -Dcucumber.filter.tags="@PRO_035_CDD_Config_RCARisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_035_CDD_Config_RCARisk
@BHFSGEP-1258
@screenshot

Feature: Project Specific - 035 - CDD Config Verification RCA Risk - Verify the scenario configuration for RCA Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification RCA Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "RCA Risk"
    Then I see value: "Personal" in field: "CodeMirror-code"
    When I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: " RcaRisk" in field: "CodeMirror-code"
    And I see value: "(RcaRisk contains a row where (CODE " in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
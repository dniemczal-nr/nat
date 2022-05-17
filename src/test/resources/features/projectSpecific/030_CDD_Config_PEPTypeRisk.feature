#mvn clean verify -Dcucumber.filter.tags="@PRO_030_CDD_Config_PEPTypeRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_030_CDD_Config_PEPTypeRisk
@BHFSGEP-888
@screenshot

Feature: Project Specific - 030 - CDD Config Verification PEPType Risk - Verify scenario configuration for PEPType Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification PEPType Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "PEP Type Risk"
    Then I see value: "Personal" in field: "CodeMirror-code"
    And I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: " PEPTypeRisk" in field: "CodeMirror-code"
    Then I see value: "(PEPTypeRisk contains a row where (CODE " in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
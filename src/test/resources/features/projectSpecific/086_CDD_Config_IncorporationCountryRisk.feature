#mvn clean verify -Dcucumber.filter.tags="@PRO_086_CDD_Config_IncorporationCountryRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_086_CDD_Config_IncorporationCountryRisk
@BHFSGEP-1357
@screenshot

Feature: Project Specific - 086 - CDD Config Verification Incorporation Country Risk - Verify scenario configuration for Incorporation Country Risk

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification Incorporation Country Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Incorporation Country Risk"
    Then I see value: "Corporate" in field: "CodeMirror-code"
    When I click button with label: "Info and Weight"
    And I click on link with text: "Geography"
    Then I see value: ".IncorporationCountryCode" in field: "CodeMirror-code"
    And I see value: "(CountryRisk contains a row where (CODE " in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
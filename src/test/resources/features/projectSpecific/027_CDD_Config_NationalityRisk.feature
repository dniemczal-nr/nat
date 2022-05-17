#mvn clean verify -Dcucumber.filter.tags="@PRO_027_CDD_Config_NationalityRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_027_CDD_Config_NationalityRisk
@BHFSGEP-885
@screenshot

Feature: Project Specific - 027 - CDD Config Verification Nationality Risk - Verify scenario configuration for Nationality Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification Nationality Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Nationality Risk"
    Then I see value: "Personal" in field: "CodeMirror-code"
    And I click button with label: "Info and Weight"
    And I click on link with text: "Geography"
    Then I see value: " CountryRisk" in field: "CodeMirror-code"
    Then I see value: ".Nationality" in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
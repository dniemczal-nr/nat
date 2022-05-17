#mvn clean verify -Dcucumber.filter.tags="@PRO_026_CDD_Config_Verification_CountryofResidenceRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_026_CDD_Config_Verification_CountryofResidenceRisk
@BHFSGEP-884
@screenshot

Feature: Project Specific - 026 - CDD Config Verification Country of Residence Risk - Verify scenario configuration for Country of Residence Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification Country of Residence Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Country of Residence Risk"
    Then I see value: "Personal" in field: "CodeMirror-code"
    And I click button with label: "Info and Weight"
    And I click on link with text: "Geography"
    Then I see value: " CountryRisk" in field: "CodeMirror-code"
    Then I see value: ".CountryOfResidence" in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
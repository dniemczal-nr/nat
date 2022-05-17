#mvn clean verify -Dcucumber.filter.tags="@PRO_034_CDD_Config_BeneficialOwnerRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_034_CDD_Config_BeneficialOwnerRisk
@BHFSGEP-899
@screenshot

Feature: Project Specific - 034 - CDD Config Verification Beneficial Owner Risk - Verify scenario configuration for Beneficial Owner Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification Beneficial Owner Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Beneficial Owner Risk"
    Then I see value: "InScopeForBoRisk" in field: "CodeMirror-code"
    When I click button with label: "Info and Weight"
    And I click on link with text: "RelatedParties"
    Then I see value: ".BeneficialOwnerRisk" in field: "CodeMirror-code"
    And I see value: ".BeneficialOwnerRisk" in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
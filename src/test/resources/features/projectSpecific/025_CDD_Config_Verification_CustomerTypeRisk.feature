#mvn clean verify -Dcucumber.filter.tags="@PRO_025_CDD_Config_Verification_CustomerTypeRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_025_CDD_Config_Verification_CustomerTypeRisk
@BHFSGEP-883
@screenshot

Feature: Project Specific - 025 - CDD Config Verification CustomerType Risk - Verify scenario configuration for CustomerType Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification CustomerType Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Customer Type Risk"
    Then I see value: "All" in field: "CodeMirror-code"
    And I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: " CustomerTypeRisk" in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
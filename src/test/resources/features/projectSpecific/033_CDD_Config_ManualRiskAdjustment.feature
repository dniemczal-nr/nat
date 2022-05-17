#mvn clean verify -Dcucumber.filter.tags="@PRO_033_CDD_Config_ManualRiskAdjustment" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_033_CDD_Config_ManualRiskAdjustment
@BHFSGEP-897
@screenshot

Feature: Project Specific - 033 - CDD Config Verification Manual Risk Adjustment - Verify scenario configuration for Manual Risk Adjustment configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification Manual Risk Adjustment
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Manual Risk Adjustment"
    Then I see value: "All" in field: "CodeMirror-code"
    When I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: ".ExternalRiskFactors" in field: "CodeMirror-code"
    And I see value: ".ExternalRiskScoreContribution" in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
#mvn clean verify -Dcucumber.filter.tags="@PRO_028_CDD_Config_CompanyFormRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_028_CDD_Config_CompanyFormRisk
@BHFSGEP-886
@screenshot

Feature: Project Specific - 028 - CDD Config Verification Company Form Risk - Verify scenario configuration for Company Form Risk configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification Company Form Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Company Form Risk"
    Then I see value: "Corporate" in field: "CodeMirror-code"
    And I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: "  CompanyFormRisk" in field: "CodeMirror-code"
    Then I see value: ".CompanyForm" in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
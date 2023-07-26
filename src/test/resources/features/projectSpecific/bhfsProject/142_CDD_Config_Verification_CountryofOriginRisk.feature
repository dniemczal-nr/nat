#mvn clean verify -Dcucumber.filter.tags="@PRO_142_CDD_Config_Verification_CountryofOriginRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_142_CDD_Config_Verification_CountryofOriginRisk
@BHFSGEP-1254
@screenshot

Feature: Project Specific - 142 - CDD_Config_Verification - Country of Origin Risk

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD_Config_Verification - Country of Origin Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Country of Origin Risk"
    Then I see value: "Personal" in field: "CodeMirror-code"
    And I click button with label: "Info and Weight"
    And I click on link with text: "Geography"
    Then I see value: "Country of origin: " in field: "CodeMirror-code"
    And I see value: " CountryRisk" in field: "CodeMirror-code"
    And I see value: ".CountryOfOrigin" in field: "CodeMirror-code"
    Then I see value: "(CountryRisk contains a row where (CODE " in field: "CodeMirror-code"
    And I see value: ".RISK_WEIGHT" in field: "CodeMirror-code"
    And I see value: ".OrganisationUnit" in field: "CodeMirror-code"

    Examples:
      | user  |
      | admin |
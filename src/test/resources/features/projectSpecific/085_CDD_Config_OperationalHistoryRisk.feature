#mvn clean verify -Dcucumber.filter.tags="@PRO_085_CDD_Config_OperationalHistoryRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_085_CDD_Config_OperationalHistoryRisk
@BHFSGEP-1358
@screenshot

Feature: Project Specific - 085 - CDD Config Verification Operational History Risk - Verify scenario configuration for Operational History Risk

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Config Verification Operational History Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Operational History Risk"
    Then I see value: "Corporate" in field: "CodeMirror-code"
    When I click button with label: "Info and Weight"
    And I click on link with text: "RelationshipDuration"
    Then I see value: ".NumberOfYearsInBusiness" in field: "CodeMirror-code"
    And I see value: "(OperationalHistoryRisk" in field: "CodeMirror-code"

    Examples:
      | user                       |
      | admin                      |
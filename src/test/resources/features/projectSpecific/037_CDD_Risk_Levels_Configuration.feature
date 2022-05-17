#mvn clean verify -Dcucumber.filter.tags="@PRO_037_CDD_Risk_Levels_Configuration" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_037_CDD_Risk_Levels_Configuration
@BHFSGEP-666
@screenshot

Feature: Project Specific - 037 - Cdd Risk Levels Configuration- Verify risk levels configured in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Cdd Risk Levels Configuration
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD"
    And I click on link in row: "1" in field "cell_RMM_RiskModelID" in section id: "RMM_RiskModelList"
    Then I see value: "Low" in field: "cell_RMM_RiskLevelName_1"
    And I see value: "0.0" in field: "cell_RMM_RiskLevelLowScore_1"
    And I see value: "50.0" in field: "cell_RMM_RiskLevelHighScore_1"
    And I see value: "1,825" in field: "cell_RMM_RiskLevelReviewPeriod_1"
    Then I see value: "Moderate" in field: "ab-value ab-read-only ab-text-field"
    And I see value: "50.0" in field: "ab-value ab-read-only ab-text-field"
    And I see value: "100.0" in field: "ab-value ab-read-only ab-text-field"
    And I see value: "1,095" in field: "ab-value ab-read-only ab-number-field"
    Then I see value: "High" in field: "ab-value ab-read-only ab-text-field"
    And I see value: "100.0" in field: "ab-value ab-read-only ab-text-field"
    And I see value: "150.0" in field: "ab-value ab-read-only ab-text-field"
    And I see value: "365" in field: "ab-value ab-read-only ab-number-field"

    Examples:
      | user                       |
      | admin                      |
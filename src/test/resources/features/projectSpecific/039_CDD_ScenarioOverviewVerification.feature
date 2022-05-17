#mvn clean verify -Dcucumber.filter.tags="@PRO_039_CDD_ScenarioOverviewVerification" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_039_CDD_ScenarioOverviewVerification
@BHFSGEP-963
@screenshot

Feature: Project Specific - 039 - CDD Scenario Overview (Enable OOTB Risk Factors) Verification - Verify support risks are ON status in scenario overview screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Scenario Overview (Enable OOTB Risk Factors) Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Overview"
    Then I see value: "Scenario Overview" in field: "cs-flex-col col-md-12"

    Examples:
      | user                       |
      | admin                      |
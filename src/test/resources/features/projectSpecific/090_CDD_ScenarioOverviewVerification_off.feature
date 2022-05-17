#mvn clean verify -Dcucumber.filter.tags="@PRO_090_CDD_ScenarioOverviewVerification_off" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_090_CDD_ScenarioOverviewVerification_off
@BHFSGEP-987
@screenshot

Feature: Project Specific - 090 - CDD Scenario Overview (Disable OOTB Risk Factors) Verification - Verify support risks are "OFF" status in scenario overview screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Scenario Overview (Disable OOTB Risk Factors) Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Overview"
    Then I see value: "Scenario Overview" in field: "cs-flex-col col-md-12"
    And I see value: "Active AML Alert" in field: "cs-flex-col cs-flex-item-stretch tab-content col sm-single-entity"
    And I see toggle header with status: "false"

    Examples:
      | user                       |
      | admin                      |
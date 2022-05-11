#mvn clean verify -Dcucumber.filter.tags="@PRO_006_WLMDjNonApplicableSanctionsStructure" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_006_WLMDjNonApplicableSanctionsStructure
@screenshot

Feature: Project Specific - 006 - WLM - Verify DJ Non Applicable Sanctions Group Structure And Fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: External Watch List Verification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->DowJones PFA"
    And I click on link with text: "DJ Non Applicable Sanctions Group"
    And I click element by id: "sys_wlm_section_ListDataNewsys_wlm_button_EditColumns2_spanicon"
    Then I compare value: "Dow Jones List Manager Edit Column" with: "Dow Jones List Manager Edit Column"

    Examples:
      | user                       |
      | admin                      |
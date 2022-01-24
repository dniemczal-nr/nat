#mvn clean verify -Dcucumber.filter.tags="@PRO_001_CddInfoListsCountryRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_001_CddInfoListsCountryRisk
@screenshot

Feature: Project Specific - 001 - Cdd Info Lists Country Risk - Verify Country info list is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Cdd Info Lists Country Risk Navigation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Shared List Management"
    And I click element by id: "sys_sm_section_prod_configurations_sort2"
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section id: "sys_sm_section_prod_configurations"
    And I click element by id: "bInfoListsParentNode"
    And I click on link with text: "CountryRisk"
    And I click button with label: "Manage Data"
    Then I compare value: "CountryRisk Data" with: "CountryRisk Data"

    Examples:
      | user                       |
      | admin                      |
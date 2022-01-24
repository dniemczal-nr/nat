#mvn clean verify -Dcucumber.filter.tags="@PRO_012_CddInfoListsAccountTypeRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_012_CddInfoListsAccountTypeRisk
@screenshot

Feature: Project Specific - 012 - Cdd Info Lists Account Type Risk - Verify Country info list is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Cdd Info Lists Country Risk Navigation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Shared List Management"
    And I click element by id: "sys_sm_section_prod_configurations_sort2"
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section id: "sys_sm_section_prod_configurations"
    And I click element by id: "bInfoListsParentNode"
    And I click on link with text: "AccountTypeRisk"
    And I click button with label: "Manage Data"
    Then I compare value: "AccountTypeRisk Data" with: "AccountTypeRisk Data"

    Examples:
      | user                       |
      | admin                      |
#mvn clean verify -Dcucumber.filter.tags="@PRO_017_Cdd_PepType_Risk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_017_Cdd_PepType_Risk
@screenshot
@ignore
  # simillar testcase in 021_CddInfo_PepType_Risk_BHFSGEP-854

Feature: Project Specific - 017 - Pep Type Risk - Verify Pep Type Risk is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Cdd Info Lists Employment Status Risk Navigation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Shared List Management"
    And I click element by id: "sys_sm_section_prod_configurations_sort2"
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section id: "sys_sm_section_prod_configurations"
    And I click element by id: "bInfoListsParentNode"
    And I click on link with text: "PEPTypeRisk"
    And I click button with label: "Manage Data"
    Then I compare value: "PEPTypeRisk Data" with: "PEPTypeRisk Data"

    Examples:
      | user  |
      | admin |
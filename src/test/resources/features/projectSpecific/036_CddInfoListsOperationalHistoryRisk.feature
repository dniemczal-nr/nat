#mvn clean verify -Dcucumber.filter.tags="@PRO_036_CddInfoListsOperationalHistoryRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_036_CddInfoListsOperationalHistoryRisk
@BHFSGEP-1256
@screenshot

Feature: Project Specific - 036 - Cdd Info Lists Operational History Risk - Verify Operational History Risk info list is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Cdd Info Lists Operational History Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Shared List Management"
    And I click element by id: "sys_sm_section_prod_configurations_sort2"
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section id: "sys_sm_section_prod_configurations"
    And I click element by id: "bInfoListsParentNode"
    And I click on link with text: "OperationalHistoryRisk"
    And I click button with label: "Manage Data"
    Then I compare value: "OperationalHistoryRisk" with: "OperationalHistoryRisk"
    And I see value: "RANGE_LOW" in field: "shared-list-data-sort-wrapper"

    Examples:
      | user                       |
      | admin                      |
#mvn clean verify -Dcucumber.filter.tags="@PRO_020_CddInfoActiveWlmAlertRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_020_CddInfoActiveWlmAlertRisk
@BHFSGEP-819
@screenshot

Feature: Project Specific - 020 - Cdd Info Active WLM Alert Risk  - Verify Active WLM Alert Risk is configured correctly in the system

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Cdd Info Active WLM Alert Risk Navigation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Shared List Management"
    And I click element by id: "sys_sm_section_prod_configurations_sort2"
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section id: "sys_sm_section_prod_configurations"
    And I click element by id: "bInfoListsParentNode"
    And I click on link with text: "ActiveWLMAlertRisk"
    Then I compare value: "ActiveWLMAlertRisk" with: "ActiveWLMAlertRisk"
    When I click button with label: "Manage Data"
    Then I compare value: "No Active WLM Alert" with: "No Active WLM Alert"

    Examples:
      | user                       |
      | admin                      |
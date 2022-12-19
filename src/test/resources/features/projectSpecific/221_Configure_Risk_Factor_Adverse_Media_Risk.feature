#mvn clean verify -Dcucumber.filter.tags="@PRO_221_Configure_Risk_Factor_Adverse_Media_Risk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_221_Configure_Risk_Factor_Adverse_Media_Risk
@BHFSGEP-6256
@screenshot

Feature: Project Specific - 221 - Configure Risk Factor -Adverse Media Risk

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Configure Risk Factor -Adverse Media Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click table header with text: "Status"
    And I click first link on table with class: "cs-flex-item-stretch"
    And I click button with label: "Detection"
    And I click button with label: "Adverse Media Risk"
    Then I see value: "Definition" in field: "form-group col-lg-12"
    When I click button with label: "Info and Weight"
    And I click on link with text: "Customer"
    Then I see value: "Adverse Media: " in field: "CodeMirror-code"
    And I see value: " AdverseMediaRisk" in field: "CodeMirror-code"
    And I see value: ".ArachnysAdverseMedia" in field: "CodeMirror-code"
    And I see value: "SHA" in field: "CodeMirror-code"
    And I see value: ".RISK_WEIGHT" in field: "CodeMirror-code"
    And I see value: "(AdverseMediaRisk contains a row where (CODE " in field: "CodeMirror-code"
    And I see value: " for a row where (CODE " in field: "CodeMirror-code"
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Shared List Management"
    And I click element by id: "sys_sm_section_prod_configurations_sort2"
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section id: "sys_sm_section_prod_configurations"
    And I click element by id: "bInfoListsParentNode"
    And I click on link with text: "AdverseMediaRisk"
    Then I compare value: "Adverse Media Risk" with: "Adverse Media Risk"
    When I click button with label: "Manage Data"
    And I click element by id: "SharedListDataSection_NS_2445_1676_SharedListDataSectionDiv_header_0"
    Then I see value: "HTS_PNDNG" in field: "shared-list-data-display"
    And I see value: "Hits pending investigation" in field: "shared-list-data-display"
    And I see value: "100" in cell: "4" in row: "5" in section id: "SharedListDataSection_NS_2445_1676_SharedListDataSectionDiv_table_wrapper"
    And I see value: "HT_RLVNT" in field: "shared-list-data-display"
    And I see value: "Relevant" in field: "shared-list-data-display"
    And I see value: "100" in cell: "4" in row: "3" in section id: "SharedListDataSection_NS_2445_1676_SharedListDataSectionDiv_table_wrapper"

    Examples:
      | user  |
      | admin |
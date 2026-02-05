#clean verify -Dcucumber.filter.tags="@SNBV8_1014a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_1014
@SNBV8_1014a

Feature: SNBV8-1014 - WLM List - Role Domain configuration - Lists

  Background:
    Given I open NetReveal Environment

  @SNBV8_1014_Lists1
  Scenario Outline: Validating Operations Supervisor Standard and Worldcheck Lists
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "Subject Worldcheck Exclusion list" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "Subject Worldcheck Exclusion list" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "Subject Worldcheck Exclusion list"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "WC APPLICABLE SANCTIONS GROUP" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "WC APPLICABLE SANCTIONS GROUP" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "WC APPLICABLE SANCTIONS GROUP"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WorldCheck List Auditing"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "WC NON APPLICABLE SANCTIONS GROUP" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "WC NON APPLICABLE SANCTIONS GROUP" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "WC NON APPLICABLE SANCTIONS GROUP"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WorldCheck List Auditing"

    Examples:
      | users         |
      | opssupervisor |

  @SNBV8_1014_Lists2
  Scenario Outline: Validating Sanctions Supervisor Standard and Worldcheck Lists
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "AML Internal List" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "AML Internal List" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "AML Internal List"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I click element by id: "back"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "Sanctions Internal List" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "Sanctions Internal List" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "Sanctions Internal List"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I click element by id: "back"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "Subject Sanctions Exclusion List" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "Subject Sanctions Exclusion List" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "Subject Sanctions Exclusion List"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I click element by id: "back"
    And I enter value: "Subject AML Exclusion List" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "Subject AML Exclusion List" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "Subject AML Exclusion List"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I click element by id: "back"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "Subject Worldcheck Exclusion list" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "Subject Worldcheck Exclusion list" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "Subject Worldcheck Exclusion list"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait for end of the processing
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "WC APPLICABLE SANCTIONS GROUP" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "WC APPLICABLE SANCTIONS GROUP" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "WC APPLICABLE SANCTIONS GROUP"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WorldCheck List Auditing"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "WC NON APPLICABLE SANCTIONS GROUP" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "WC NON APPLICABLE SANCTIONS GROUP" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "WC NON APPLICABLE SANCTIONS GROUP"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WorldCheck List Auditing"

    Examples:
      | users           |
      | sanctsupervisor |

  @SNBV8_1014_Lists3
  Scenario Outline: Validating SSU Supervisor Standard and Worldcheck Lists
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "SSU Internal List" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "SSU Internal List" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "SSU Internal List"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I click element by id: "back"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "Subject SSU Exclusion List" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "Subject SSU Exclusion List" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "Subject SSU Exclusion List"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I click element by id: "back"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "Subject Worldcheck Exclusion list" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "Subject Worldcheck Exclusion list" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "Subject Worldcheck Exclusion list"
    And I click button with label: "Export List"
    Then I assert that the title of the page contains: "Standard List Manager - Export"
    When I click element by id: "back"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WLM List Auditing"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "WC APPLICABLE SANCTIONS GROUP" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "WC APPLICABLE SANCTIONS GROUP" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "WC APPLICABLE SANCTIONS GROUP"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WorldCheck List Auditing"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I wait here for: "3" seconds
    And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I enter value: "WC NON APPLICABLE SANCTIONS GROUP" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I wait here for: "1" seconds
    Then I see value: "WC NON APPLICABLE SANCTIONS GROUP" in field: "LIST_DEFINITION_NAME sorting_1"
    When I click on link with text: "WC NON APPLICABLE SANCTIONS GROUP"
    And I click button with label: "List Auditing"
    Then I assert that the title of the page contains: "WorldCheck List Auditing"

    Examples:
      | users         |
      | ssusupervisor |
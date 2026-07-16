#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3267
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3267] Create/Edit/Remove Worldcheck List Filters
  As a Risk System Manager
  I want to create, configure, and manage Worldcls
  check list filters
  So that I can control data visibility and filtering rules

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Complete lifecycle of Worldcheck List Filter management
    When I log into NetReveal as "<user>"

    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"

    And I enter value: "WORLDCHECK" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click on element with XPath: "//td/a[contains(text(), 'WORLDCHECK')]"

    When I click button with label: "Create Filter"

    And I generate random value in variable: "FILTER_NAME" with prefix: "VMNRUPGRX-3267_"
    And I enter value: "FILTER_NAME->" to text field with Id: "sys_wlm_section_CreateFilter__sys_wlm_field_createFilterName"
    And I click element by id: "Save"
    And I wait for 3 seconds

    When I click element by text: "FILTER_NAME->"
    And I enter value: "(" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterOpenBrackets"
    And I enter value: ")" to text field: "COND_CLOSE_BRACKETS"
    And I click button with label: "Add"
    And I select value: "OR" from dropdown list with name: "OPERATOR"
    And I enter value: "(" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterOpenBrackets"
    And I enter value: ")" to text field: "COND_CLOSE_BRACKETS"
    And I click button with label: "Add"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Submit"
    And I click button with label: "Back"

    When I click on element with XPath: "//tr[td/a/span[text()='FILTER_NAME->']]/td[contains(@class, 'editRow')]/a"

    And I generate random value in variable: "FILTER_NAME_V2" with prefix: "VMNRUPGRX-3267_v2_"
    And I enter value: "FILTER_NAME_V2->" to text field with Id: "sys_wlm_section_EditFilter__sys_wlm_field_createFilterName"
    And I click element by id: "Save"

    When I click on element with XPath: "//tr[td/a/span[text()='FILTER_NAME_V2->'] and td/a[@title='Active: No']]//a[@title='Active: No']"
    And I click element by id: "Save"

    When I click on element with XPath: "//tr[td/a/span[text()='FILTER_NAME_V2->'] and td/a[@title='Active: Yes']]//a[@title='Active: Yes']"
    And I click element by id: "Save"

    And I click on element with XPath: "//tr[td/a/span[text()='FILTER_NAME_V2->']]/td[contains(@class, 'Delete')]/a"

    And I click element by id: "Delete"

    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |

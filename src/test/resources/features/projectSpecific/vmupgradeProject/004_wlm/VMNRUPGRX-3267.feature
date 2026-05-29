#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3267
@wlm_regression
@full_regression
@wlm_regression_set_02

Feature: [VMNRUPGRX-3267] Create/Edit/Remove World check List Filters

  Background:
  Given I open NetReveal Environment
  Scenario Outline: Create/Edit/Remove World check List Filters


          #Before running this scenario, ensure that there is no filter with name "VMNRUPGRX-3267" in the system. If such filter exists, please delete it.

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I enter value: "WORLDCHECK" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click on element with XPath: "//td/a[contains(text(), 'WORLDCHECK')]"
    When I click button with label: "Create Filter"
    And I enter value: "VMNRUPGRX-3267" to text field with Id: "sys_wlm_section_CreateFilter__sys_wlm_field_createFilterName"
    And I click element by id: "Save"
    When I click element by text: "VMNRUPGRX-3267"
    And I enter value: "(" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterOpenBrackets"
    And I enter value: ")" to text field: "COND_CLOSE_BRACKETS"
    And I click button with label: "Add"
    When I select value: "OR" from dropdown list with name: "OPERATOR"
    And I enter value: "(" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterOpenBrackets"
    And I enter value: ")" to text field: "COND_CLOSE_BRACKETS"
    And I click button with label: "Add"
    And I click on checkbox with name: "allbox"
    And I click button with label: "Submit"
    And I click button with label: "Back"
    When I click on element with XPath: "//tr[td/a/span[contains(text(), '3267')]]/td[contains(@class, 'editRow')]/a"
    And I enter value: "ABC.....XYZ" to text field: "FILTER_DESCRIPTION"
    And I click element by id: "Save"
    When I click on element with XPath: "//tr[td/a/span[text()='VMNRUPGRX-3267'] and td/a[@title='Active: No']]//a[@title='Active: No']"
    And I click element by id: "Save"
    When I click on element with XPath: "//tr[td/a/span[text()='VMNRUPGRX-3267'] and td/a[@title='Active: Yes']]//a[@title='Active: Yes']"
    And I click element by id: "Save"
    And I click on element with XPath: "//tr[td/a/span[contains(text(), '3267')]]/td[contains(@class, 'Delete')]/a"
    And I click element by id: "Delete"
    And I logout

    Examples:
      | user  |
      |test_lpe_risksysmgr |
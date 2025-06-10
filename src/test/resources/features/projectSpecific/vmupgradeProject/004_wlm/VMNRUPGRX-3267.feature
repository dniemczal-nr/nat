#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3267
@wlm_regression
@full_regression
@zn_testing

Feature: [VMNRUPGRX-3267] Create/Edit/Remove World check List Filters

  Background:
  Given I open NetReveal Environment
  Scenario Outline: Create/Edit/Remove World check List Filters

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I open menu item: "Watchlist Manager->Lists->Worldcheck"
    #And I click element by text: "List Name"
    Then I enter value: "worldcheck" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click on element with XPath: "/html/body/table/tbody/tr/td[1]/div/div[2]/div/div/div[2]/div/div/div[4]/div/div[2]/table/tbody/tr/td[2]/a"
    Then I click button with label: "Create Filter"
    #And I enter value: "VMNRUPGRX-3267" to filter field: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[2]/form/table/tbody/tr/td[1]/span[2]/input"
    #And I enter value: "VMNRUPGRX-3267" to text field: "Filter Name"
    And I enter value: "VMNRUPGRX-3267" to text field with Id: "sys_wlm_section_CreateFilter__sys_wlm_field_createFilterName"
    Then I click on element with XPath: "/html/body/table/tbody/tr[2]/td/div/div[2]/div/div/div[3]/div/div[2]/a[2]"
    Then I click element by text: "VMNRUPGRX-3267"
    Then I enter value: "(" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterOpenBrackets"
    Then I enter value: ")" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterCloseBrackets"
    Then I click button with label: "Add"
    Then I enter value: "OR" to text field with Id: "sys_wlm_section_listFiltersDetailList__OPERATOR__1"
    Then I enter value: "(" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterOpenBrackets"
    Then I enter value: ")" to text field with Id: "sys_wlm_section_ListFilterDetails__sys_wlm_field_FilterCloseBrackets"
    Then I click button with label: "Add"
    Then I click button with label: "Submit"


    #And I click on element with XPath: ""
    Examples:
      | user  |
      |test_lpe_risksysmgr |
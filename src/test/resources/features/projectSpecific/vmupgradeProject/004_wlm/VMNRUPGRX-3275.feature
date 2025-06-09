#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3275" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3275
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3275] - Additional AML and WLM datasets - WLM data source

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Manager"
    Then I click element with label: "AML Analytics FF"
    Then I get table with name "sys_wlm_section_DS_Fields_not_editable_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field      | value                     |
      | Field Name | subject_company_name      |
      | Field Name | subject_cor_code          |
      | Field Name | subject_type_code         |
      | Field Name | subject_residence_country |
    Then I click element with label: "Subjects VM"
    Then I get table with name "sys_wlm_section_DS_Fields_not_editable_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field      | value                     |
      | Field Name | subject_company_name      |
      | Field Name | subject_cor_code          |
      | Field Name | subject_type_code         |
      | Field Name | subject_residence_country |
    Then I click element with label: "Subjects VM FF"
    Then I get table with name "sys_wlm_section_DS_Fields_not_editable_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field      | value                     |
      | Field Name | subject_company_name      |
      | Field Name | subject_cor_code          |
      | Field Name | subject_type_code         |
      | Field Name | subject_residence_country |
    Then I click element with label: "Employees VM FF"
    Then I get table with name "sys_wlm_section_DS_Fields_not_editable_listTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field      | value                     |
      | Field Name | subject_company_name      |
      | Field Name | subject_cor_code          |
      | Field Name | subject_type_code         |
      | Field Name | subject_residence_country |
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I enter value: "Subjects_DS" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click on element with XPath: "/html/body/table/tbody/tr/td[1]/div/div[2]/div/div/div[2]/div/div/div[4]/div/div[2]/table/tbody/tr/td[2]/a"
    Then I get table with name "sys_wlm_section_ListData_StdList_listTable" and check if provided columns exists
      | SUBJECT_COMPANY_NAME      |
      | SUBJECT_COR_CODE          |
      | SUBJECT_TYPE_CODE         |
      | SUBJECT_RESIDENCE_COUNTRY |
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
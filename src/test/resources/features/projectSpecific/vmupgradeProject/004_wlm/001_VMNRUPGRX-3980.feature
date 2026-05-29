#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3980" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3980
@wlm_regression
@full_regression
@wlm_regression_set_01

Feature: [001_VMNRUPGRX-3980] - Verify Management of IET WLM Alert Types via Maintenance Screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if IET WLM Alert Types can be managed via Maintenance screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->IET WLM Alert Types"
    #Step2
    And I execute the following query and get list of Alert Type Codes
      | SELECT ALERTTYPE_CODE FROM VM_IETWLM_ALERTTYPE |
    Then I assert that I can see all database values in the table with id "VMIETWLM_AlertTypeList_listTable"
    # Step3
    When I click button with label: "Add Alert Type"
    Then I assert that I can see any element with the following texts
      | Code        |
      | Description |
      | Enabled     |
      | Hint        |
    # Step4
    When I enter value: "1234567890123456789012345678901234567890123451167890" to text field with Id: "VMIETWLM_AlertType_Add__VMIETWLM_AlertType_Code"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttestte" to text field with Id: "VMIETWLM_AlertType_Add__VMIETWLM_AlertType_Description"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10027 - Code exceeds maximum length of 50."
    # Step5
    When I enter value: "test123" to text field with Id: "VMIETWLM_AlertType_Add__VMIETWLM_AlertType_Code"
    And I enter value: "test" to text field with Id: "VMIETWLM_AlertType_Add__VMIETWLM_AlertType_Description"
    And I click on checkbox with id: "checkbox_VMIETWLM_AlertType_Add__VMIETWLM_AlertType_IsActive"
    And I click button with label: "Submit"
    And I wait for end of the processing
    Then I assert that I can see any element with the following texts
      | IET WLM Alert Type List |
      | test123                 |
      | test                    |
    When I execute the following query and get list of Alert Type Codes
      | SELECT ALERTTYPE_CODE FROM VM_IETWLM_ALERTTYPE |
    Then I assert that I can see all database values in the table with id "VMIETWLM_AlertTypeList_listTable"
    # Step6
    When I click link with title: "Alert Type Code: test123"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_Description"
    And I click on checkbox with id: "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive"
    And I click button with label: "Submit"
    And I click link with title: "Alert Type Code: test123"
    And I check that text field with Id: "VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_Description" has "250" characters
    And I click button with label: "Submit"
    And I wait here for: "4" seconds
    And I execute the following query and get list of Alert Type Desc
      | SELECT ALERTTYPE_DESC FROM VM_IETWLM_ALERTTYPE |
    Then I assert that I can see all database values in the table with id "VMIETWLM_AlertTypeList_listTable"
    #Step9
    When I hover over element using xpath: "//table[@id='VMIETWLM_AlertTypeList_listTable']//tr[.//td[contains(@class,'cell_VMIETWLM_AlertTypeList_Code')]//span[normalize-space()='test123']]//ul[contains(@class,'ab-column-options')]" and click element using xpath: "//table[@id='VMIETWLM_AlertTypeList_listTable']//tr[.//td[contains(@class,'cell_VMIETWLM_AlertTypeList_Code')]//span[normalize-space()='test123']]//a[normalize-space()='Edit Alert Type']"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetesttesttesttesttesttesttesttesttesttesttesttesttetest123" to text field with Id: "VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_Description"
    And I click on checkbox with id: "checkbox_VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_IsActive"
    And I click button with label: "Submit"
    And I click link with title: "Alert Type Code: test123"
    And I check that text field with Id: "VMIETWLM_AlertType_Edit__VMIETWLM_AlertType_Description" has "250" characters
    And I click button with label: "Submit"
    And I wait here for: "4" seconds
    And I execute the following query and get list of Alert Is Active
      | SELECT IS_ACTIVE FROM VM_IETWLM_ALERTTYPE |
    Then I assert that I can see all database values in the table with id "VMIETWLM_AlertTypeList_listTable"
    When I hover over element using xpath: "//table[@id='VMIETWLM_AlertTypeList_listTable']//tr[.//td[contains(@class,'cell_VMIETWLM_AlertTypeList_Code')]//span[normalize-space()='test123']]//ul[contains(@class,'ab-column-options')]" and click element using xpath: "//table[@id='VMIETWLM_AlertTypeList_listTable']//tr[.//td[contains(@class,'cell_VMIETWLM_AlertTypeList_Code')]//span[normalize-space()='test123']]//a[normalize-space()='Delete Alert Type']"
    And I click button with label: "Delete"
    And I wait here for: "4" seconds
    And I execute the following query and get list of Alert Type Codes
      | SELECT ALERTTYPE_CODE FROM VM_IETWLM_ALERTTYPE |
    Then I assert that I can see all database values in the table with id "VMIETWLM_AlertTypeList_listTable"
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
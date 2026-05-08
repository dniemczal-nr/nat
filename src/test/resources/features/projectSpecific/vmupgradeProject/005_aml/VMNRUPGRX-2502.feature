#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-2502" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2502
@aml_regression
@aml_regression_set_01
@full_regression

Feature: [VMNRUPGRX-2502] - In Contributing transaction section Transaction id and Account id is in ‘Read only’ Format , it should be Hyperlink

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Audit Log Entry at Alert Details
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
    And I hove over Key Actions button
    Then I assert that Key Action "Create Disclosure" is not present on Alert Details Page
    And I assert that Key Action "Create NCA Disclosure" is present on Alert Details Page
    When I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_1VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hove over Key Actions button
    Then I assert that Key Action "Create Disclosure" is not present on Alert Details Page
    And I assert that Key Action "Create NCA Disclosure" is present on Alert Details Page
    When I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_1VM_AML_CreateSARCaseOneClick_CA440EIM_Toolbar_Item_1684_button23']"
    And I hove over Key Actions button
    Then I assert that Key Action "Create Disclosure" is not present on Alert Details Page
    And I assert that Key Action "Create NCA Disclosure" is present on Alert Details Page

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5575" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5575
@2.9_regression
@full_regression
@aml_regression

Feature: [VMNRUPGRX-5575][NU-2760] Discrepancy Between a Manual Alert and Manual Case Product Code Dropdown Value

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify values for Product Code dropdowns
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateSARCaseOneClick_CA440EIM_Toolbar_Item_1684_button23']"
    Then I assert that all values in dropdown field "VMAML_CaseDetails_SAR__VM_AML_PRODUCT_CODE" are among the following values
      | #NPCC Non-Personal Credit Card                                 |
      | #NPKMT Non-Personal Kapiti Money Transmission                  |
      | #NPKO Non-Personal Kapiti Other                                |
      | #NPL Non-Personal Loan                                         |
      | #NPMT Non-Personal Money Transmission                          |
      | #NPO Non-Personal Other                                        |
      | #NPS Non-Personal Savings                                      |
      | #PCC Personal Credit Card                                      |
      | #PFE Personal Financially Excluded                             |
      | #PKMT Personal Kapiti Money Transmission ( currency accounts ) |
      | #PKO Personal Kapiti Other                                     |
      | #PL Personal Loan                                              |
      | #PM Personal Mortgage                                          |
      | #PMT Personal Money Transmission                               |
      | #PO Personal Other                                             |
      | #PS Personal Savings                                           |
    When I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_1VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    Then I assert that all values in dropdown field "VMAML_CaseDetails_DAML__VM_AML_PRODUCT_CODE" are among the following values
      | #NPCC Non-Personal Credit Card                                 |
      | #NPKMT Non-Personal Kapiti Money Transmission                  |
      | #NPKO Non-Personal Kapiti Other                                |
      | #NPL Non-Personal Loan                                         |
      | #NPMT Non-Personal Money Transmission                          |
      | #NPO Non-Personal Other                                        |
      | #NPS Non-Personal Savings                                      |
      | #PCC Personal Credit Card                                      |
      | #PFE Personal Financially Excluded                             |
      | #PKMT Personal Kapiti Money Transmission ( currency accounts ) |
      | #PKO Personal Kapiti Other                                     |
      | #PL Personal Loan                                              |
      | #PM Personal Mortgage                                          |
      | #PMT Personal Money Transmission                               |
      | #PO Personal Other                                             |
      | #PS Personal Savings                                           |
    When I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    Then I assert that all values in dropdown field "VMAML__ManualAlertDetails_v32__PRODUCT_CODE" are among the following values
      | #NPCC Non-Personal Credit Card                                 |
      | #NPKMT Non-Personal Kapiti Money Transmission                  |
      | #NPKO Non-Personal Kapiti Other                                |
      | #NPL Non-Personal Loan                                         |
      | #NPMT Non-Personal Money Transmission                          |
      | #NPO Non-Personal Other                                        |
      | #NPS Non-Personal Savings                                      |
      | #PCC Personal Credit Card                                      |
      | #PFE Personal Financially Excluded                             |
      | #PKMT Personal Kapiti Money Transmission ( currency accounts ) |
      | #PKO Personal Kapiti Other                                     |
      | #PL Personal Loan                                              |
      | #PM Personal Mortgage                                          |
      | #PMT Personal Money Transmission                               |
      | #PO Personal Other                                             |
      | #PS Personal Savings                                           |
    And I logout

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_inv        |
      | test_lpe_supr       |
      | test_lpe_snrinv     |




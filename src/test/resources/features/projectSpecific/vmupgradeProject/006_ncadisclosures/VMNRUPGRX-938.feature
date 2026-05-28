#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-938 -Dheadless=false

@VMNRUPGRX-938
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-938] 2 New NCA Disclosure ->2.5 Defence Section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if 2 New NCA Disclosure ->2.5 Defence Section is working correctly
    When I log into NetReveal as "<user>"
    And I wait here for: "4" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    #3 verify action
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    Then I assert that I can see any element with the following ids
      | DISC_DefencePoCAtab                                |
      | checkbox_DISC_DefencePoCA__DISC_Conceal            |
      | checkbox_DISC_DefencePoCA__DISC_Arranging          |
      | checkbox_DISC_DefencePoCA__DISC_Aquiring           |
      | checkbox_DISC_DefencePoCA__DISC_FundsToFraudLedger |
      | checkbox_DISC_DefencePoCA__DISC_FundsToOverseas    |
      | checkbox_DISC_DefencePoCA__DISC_UKNexusActivity    |
      | cancel                                             |
      | DISC_DefencePoCADISC_EditDefence_Validate0         |
    When I click button with label: "Validate and Save"
    Then I assert that I can see any element with the following texts
      | Defence ***VALIDATE*** |
    And I should see message: "WRN5657 - You must select at least one Prohibited Act."
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_FundsToFraudLedger" is selected
    When I click button with label: "Validate and Save"
    Then I assert that I cannot see any element with the following texts
      | Defence ***VALIDATE*** |
    When I click on element with XPath: "//a[@class='node selected' and contains(.,'Defence')]"
    Then I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Arranging" is selected
    And I click button with label: "Validate and Save"
    Then I assert that I cannot see any element with the following texts
      | Defence ***VALIDATE*** |
    #7
    When I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "TACT" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    Then I assert that I can see any element with the following texts
      | Defence ***VALIDATE*** |
    When I click on element with XPath: "//a[@class='node selected' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    #9
    Then I assert that I can see any element with the following ids
      | DISC_DefenceTacttab                                |
      | checkbox_DISC_DefenceTact__DISC_Funding            |
      | checkbox_DISC_DefenceTact__DISC_Arranging          |
      | checkbox_DISC_DefenceTact__DISC_Concerned          |
      | checkbox_DISC_DefenceTact__DISC_Possession         |
      | checkbox_DISC_DefenceTact__DISC_Insuring           |
      | checkbox_DISC_DefenceTact__DISC_FundsToFraudLedger |
      | checkbox_DISC_DefenceTact__DISC_FundsToOverseas    |
      | checkbox_DISC_DefenceTact__DISC_UKNexusActivity    |
      | cancel                                             |
      | DISC_DefenceTactDISC_EditDefence_Validate0         |
    When I click button with label: "Validate and Save"
    Then I assert that I can see any element with the following texts
      | Defence ***VALIDATE*** |
    And I should see message: "WRN5657 - You must select at least one Prohibited Act."
    And I ensure checkbox id "checkbox_DISC_DefenceTact__DISC_Funding" is selected
    When I click button with label: "Validate and Save"
    Then I assert that I cannot see any element with the following texts
      | Defence ***VALIDATE*** |
    When I click on element with XPath: "//a[@class='node selected' and contains(.,'Defence')]"
    And I ensure checkbox id "checkbox_DISC_DefenceTact__DISC_Arranging" is selected
    And I click button with label: "cancel"
    Then I assert that I cannot see any element with the following texts
      | Defence ***VALIDATE*** |
    And I assert that I can see any element with the following ids
      | DISC_ValidatingAndSubmittingFormtab |
    And I logout

    Examples:
      | user          |
      | test_lpe_inv  |
      | test_lpe_mgr  |
      | test_lpe_supr |

#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2490 -Dheadless=false

@VMNRUPGRX-2490
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-2490] Disclosure >> Reporting Details & Reason >> Report Details - When unchecking Defence requested Check-box then Confirmation pop-up is not showing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if unchecking Defence requested Check-box then Confirmation pop-up is not showing
    When I am on Main Menu
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateSARCaseOneClick_CA440EIM_Toolbar_Item_1684_button23_spanicon']"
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
    And I ensure checkbox id "checkbox_DISC_Disc_ReportDetails__DISC_Disc_DefenceRequested" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    Then I assert that I can see any element with the following ids
      | DISC_DefencePoCAtab                                |
      | checkbox_DISC_DefencePoCA__DISC_Conceal            |
      | checkbox_DISC_DefencePoCA__DISC_Arranging          |
      | checkbox_DISC_DefencePoCA__DISC_Aquiring           |
      | checkbox_DISC_DefencePoCA__DISC_FundsToFraudLedger |
      | checkbox_DISC_DefencePoCA__DISC_FundsToOverseas    |
      | checkbox_DISC_DefencePoCA__DISC_UKNexusActivity    |
    #6
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I ensure the checkbox with id "checkbox_DISC_Disc_ReportDetails__DISC_Disc_DefenceRequested" is deselected
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "DISC_ConfirmDisclosureDefenceDISC_ConfirmDefence1"
    Then I ensure that element with Xpath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]" is not present
    And I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]" is not present
    And I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]" is not present
    #8
    When I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I ensure checkbox id "checkbox_DISC_Disc_ReportDetails__DISC_Disc_DefenceRequested" is selected
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    Then I assert that I can see any element with the following ids
      | DISC_DefencePoCAtab                                |
      | checkbox_DISC_DefencePoCA__DISC_Conceal            |
      | checkbox_DISC_DefencePoCA__DISC_Arranging          |
      | checkbox_DISC_DefencePoCA__DISC_Aquiring           |
      | checkbox_DISC_DefencePoCA__DISC_FundsToFraudLedger |
      | checkbox_DISC_DefencePoCA__DISC_FundsToOverseas    |
      | checkbox_DISC_DefencePoCA__DISC_UKNexusActivity    |
    #9
    When I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I ensure the checkbox with id "checkbox_DISC_Disc_ReportDetails__DISC_Disc_DefenceRequested" is deselected
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "DISC_ConfirmDisclosureDefenceDISC_CancelConfirm2"
    And I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    Then I assert that I can see any element with the following ids
      | DISC_DefencePoCAtab                                |
      | checkbox_DISC_DefencePoCA__DISC_Conceal            |
      | checkbox_DISC_DefencePoCA__DISC_Arranging          |
      | checkbox_DISC_DefencePoCA__DISC_Aquiring           |
      | checkbox_DISC_DefencePoCA__DISC_FundsToFraudLedger |
      | checkbox_DISC_DefencePoCA__DISC_FundsToOverseas    |
      | checkbox_DISC_DefencePoCA__DISC_UKNexusActivity    |

    Examples:
      | user  |
      | admin |

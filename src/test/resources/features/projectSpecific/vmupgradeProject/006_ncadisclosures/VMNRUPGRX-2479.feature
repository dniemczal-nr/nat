#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2479 -Dheadless=false

@VMNRUPGRX-2479
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-2479] NCA Disclosures Step 5: Able to Navigate to Defence screen with no Report Type

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if able to Navigate to Defence screen with no Report Type
    When I am on Main Menu
    When I log into NetReveal as "<user>"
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
    And I ensure that element with Xpath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]" is not present
    And I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]" is not present
    And I ensure that element with Xpath: "//a[@class='node' and contains(text(),'Location') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    Then I assert that I can see any element with the following ids
      | DISC_Disc_ReportDetails_DAMLtab                                     |
      | DISC_Disc_RelatedReportstab                                         |
      | DISC_Disc_ReportDetails_DAML__NCA_REPORT_TYPE                       |
      | checkbox_DISC_Disc_ReportDetails_DAML__DISC_Disc_DefenceRequested_1 |
    When I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    Then I assert that I can see any element with the following ids
      | DISC_DefencePoCAtab                                |
      | checkbox_DISC_DefencePoCA__DISC_Conceal            |
      | checkbox_DISC_DefencePoCA__DISC_Arranging          |
      | checkbox_DISC_DefencePoCA__DISC_Aquiring           |
      | checkbox_DISC_DefencePoCA__DISC_FundsToFraudLedger |
      | checkbox_DISC_DefencePoCA__DISC_FundsToOverseas    |
      | checkbox_DISC_DefencePoCA__DISC_UKNexusActivity    |
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    When I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[@class='node' and contains(text(),'Future Specified Activity') and contains(text(),'VALIDATE')]"
    And I enter value: "NAT - MK" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityDescription"
    And I enter value: "123" to text field with Id: "DISC_step5_FutureActivity__DISC_ActivityValue"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

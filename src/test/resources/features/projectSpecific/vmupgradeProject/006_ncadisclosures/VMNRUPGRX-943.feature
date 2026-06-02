#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-943 -Dheadless=false

@VMNRUPGRX-943
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-943] 2 New NCA Disclosure ->2.5.4 Address

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if 2 New NCA Disclosure ->2.5.4 Address is working correctly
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
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "NAT - MK" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[@class='node' and contains(.,'Defence') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_DISC_DefencePoCA__DISC_Conceal" is selected
    And I click button with label: "Validate and Save"
    #3 verify action
    And I click on element with XPath: "//a[@class='node' and contains(.,'Location') and contains(.,'VALIDATE')]"
    Then I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Address" is selected
    When I click button with label: "cancel"
    Then I assert that I can see any element with the following ids
      | DISC_ValidatingAndSubmittingFormtab |
    And I assert that I cannot see any element with the following texts
      | Address ***VALIDATE*** |
    #4
    When I click on element with XPath: "//a[@class='node selected' and contains(.,'Location') and contains(.,'VALIDATE')]"
    And I ensure checkbox id "checkbox_VMDISC_step5_Location__VMDISC_Loc_Address" is selected
    And I click button with label: "Validate and Save"
    Then I assert that I can see any element with the following texts
      | Address ***VALIDATE*** |
    #5
    When I click on element with XPath: "//a[@class='node' and contains(.,'Address') and contains(.,'VALIDATE')]"
    #6
    Then I assert that I can see any element with the following ids
      | VMDISC_step5_LocationAddress__VMDISC_BuildingNumberName |
      | VMDISC_step5_LocationAddress__VMDISC_Street             |
      | VMDISC_step5_LocationAddress__VMDISC_District           |
      | VMDISC_step5_LocationAddress__VMDISC_TownCity           |
      | VMDISC_step5_LocationAddress__VMDISC_County             |
      | VMDISC_step5_LocationAddress__VMDISC_Postcode           |
      | VMDISC_step5_LocationAddress__COUNTRY_CODE              |
      | cancel                                                  |
      | VMDISC_step5_LocationAddressVMDISC_LocAddress_Validate1 |
    #7
    And I assert that field with id "VMDISC_step5_LocationAddress__VMDISC_BuildingNumberName" is mandatory
    And I assert that field with id "VMDISC_step5_LocationAddress__COUNTRY_CODE" is mandatory
    And I assert that field with id "VMDISC_step5_LocationAddress__VMDISC_Street" is mandatory
    And I assert that field with id "VMDISC_step5_LocationAddress__VMDISC_Postcode" is mandatory
    When I click button with label: "Validate and Save"
    Then I should see message: "CFG-10021 - Street is mandatory."
    And I should see message: "CFG-10021 - Building Number or Name is mandatory."
    And I should see message: "CFG-10021 - Postcode is mandatory."
    And I should see message: "CFG-10021 - Country is mandatory."
    And I assert that I can see any element with the following texts
        | Address ***VALIDATE*** |
    #8
    When I enter value: "testtesttesttesttesttesttesttesttesttesttestt12345" to text field with Id: "VMDISC_step5_LocationAddress__VMDISC_BuildingNumberName"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttestt12345" to text field with Id: "VMDISC_step5_LocationAddress__VMDISC_Street"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttestt12345" to text field with Id: "VMDISC_step5_LocationAddress__VMDISC_District"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttestt12345" to text field with Id: "VMDISC_step5_LocationAddress__VMDISC_TownCity"
    And I enter value: "testtesttesttesttesttesttesttesttesttesttestt12345" to text field with Id: "VMDISC_step5_LocationAddress__VMDISC_County"
    And I enter value: "testtesttesttes12345" to text field with Id: "VMDISC_step5_LocationAddress__VMDISC_Postcode"
    And I select a random value from the dropdown with id "VMDISC_step5_LocationAddress__COUNTRY_CODE"
    And I click button with label: "Validate and Save"
    Then I assert that I cannot see any element with the following texts
        | Address ***VALIDATE*** |
    And I should see message: "CFG-20009 - Workflow action completed."
    When I click on element with XPath: "//a[@class='node selected' and contains(.,'Address')]"
    And I select value: "Poland" from dropdown list with name: "COUNTRY_CODE"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user          |
      | test_lpe_inv  |
      | test_lpe_mgr  |
      | test_lpe_supr |

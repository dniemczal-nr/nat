#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-882" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-882
@ncadisclosures_regression2
@ncadisclosures_regression_set_01
@full_regression

Feature: [VMNRUPGRX-882] - New NCA Disclosure -> 2.1 Reporting Source section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify section and actions at Step 1: Reporting Source
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_ReportingSource']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reporting Source']"
    And I assert that I can see any element with the following texts
      | NCA Organisation ID   |
      | Business Unit Name    |
      | Reporting Outlet Name |
      | Cancel                |
      | Validate and Save     |
    And I select a random value from the dropdown with id "DISC_VM_Step1_SearchRepSrc_1__BRANCH_ID"
    And I click button with label: "Validate and Save"
    And I remember value from drop-down field with id "DISC_VM_Step1_SearchRepSrc_1__BRANCH_ID" and store it as "branchSelected"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I remember value at "//*[@id='DISC_Disc_ReportDetails__DISC_Disc_Name']" and store it as "branchFromReportDetails"
    Then I compare scenario variable "branchSelected" with scenario variable "branchFromReportDetails"
    And I assert the following fields by id have any value
      | DISC_Disc_ReportDetails__DISC_ReportAddressDetailsBuildingNumberName |
      | DISC_Disc_ReportDetails__DISC_ReportAddressDetailsCity               |
      | DISC_Disc_ReportDetails__DISC_ReportAddressDetailsPostcode           |
      | DISC_Disc_ReportDetails__COUNTRY_CODE                                |
    When I click on element with XPath: "//div[@id='outerSectionDISC_ReportingSource']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reporting Source']"
    And I select first value from dropdown list with id: "DISC_VM_Step1_SearchRepSrc_1__BRANCH_ID"
    And I click button with label: "Validate and Save"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    Then I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_Disc_Name" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsBuildingNumberName" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsCity" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__DISC_ReportAddressDetailsPostcode" is empty
    And I ensure that value in field with id "DISC_Disc_ReportDetails__COUNTRY_CODE" is empty

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

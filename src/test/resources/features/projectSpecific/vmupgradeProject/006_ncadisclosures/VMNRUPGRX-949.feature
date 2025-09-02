#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-949 -Dheadless=false

@VMNRUPGRX-949
@ncadisclosures_regression
@full_regression
@tz_testing

Feature: [VMNRUPGRX-949] 2 New NCA Disclosure ->2.4.1 Reporting Details Section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if  New NCA Disclosure ->2.4.1 Reporting Details Section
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
    #3
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    Then I assert that I can see any element with the following ids
      | DISC_Disc_ReportDetails_DAMLtab |
      | DISC_Disc_RelatedReportstab     |
    #4
    And I assert that I can see any element with the following ids
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_Name_1                                 |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_BuildingNumberName_1                   |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_Street_1                               |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_District_1                             |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_TownCity_1                             |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_County_1                               |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_PostCode_1                             |
      | DISC_Disc_ReportDetails_DAML__COUNTRY_CODE                                     |
      | DISC_Disc_ReportDetails_DAML__NCA_REPORT_TYPE                                  |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_NCAAlertCode_1                         |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_NCAStorApplicationReferenceNumber_1    |
      | DISC_Disc_ReportDetails_DAML__DISC_Disc_NCACifasCaseNumber_1                   |
      | checkbox_DISC_Disc_ReportDetails_DAML__DISC_Disc_FundsToVictim_1               |
      | checkbox_DISC_Disc_ReportDetails_DAML__DISC_Disc_FurtherInformation_CheckBox_1 |
      | checkbox_DISC_Disc_ReportDetails_DAML__DISC_Disc_DefenceRequested_1            |
      | checkbox_DISC_Disc_ReportDetails_DAML__DISC_Disc_ThresholdVariationRequested_1 |
      | DISC_Disc_ReportDetails_DAMLDISC_Disc_Cancel_41                                |
      | DISC_Disc_ReportDetails_DAMLDISC_Disc_ReportDetails_ValidateAndSave_12         |
    And I assert that I can see any element with the following texts
      | Reporting Institution |
    #5
    And I assert that field with id "DISC_Disc_ReportDetails_DAML__NCA_REPORT_TYPE" is mandatory
    And I ensure that dropdown list with id "DISC_Disc_ReportDetails_DAML__NCA_REPORT_TYPE" has no value select
    When I click button with label: "Validate and Save"
    Then I should see message: "CFG-10021 - Report Type is mandatory."
    When I click element by id: "DISC_Disc_ReportDetails_DAMLtab"
    Then I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | PoCA  | NCA_REPORT_TYPE     |
      | TACT  | NCA_REPORT_TYPE     |
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | Afghanistan | COUNTRY_CODE        |
      | Djibouti    | COUNTRY_CODE        |
      | Poland      | COUNTRY_CODE        |
      | Zimbabwe    | COUNTRY_CODE        |
    #7








    Examples:
      | user         |
      | test_lpe_inv |
#      | test_lpe_mgr       |
#      | test_lpe_supr      |

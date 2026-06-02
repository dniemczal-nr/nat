#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-927 -Dheadless=false

@VMNRUPGRX-927
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-927] - New NCA Disclosure ->2.4 Reporting Details and Reasons Section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure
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
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    # Checking if Reporting Details and Reasons text is present and red
    And I assert that I can see any element with text "Yes *" at XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[1]/td[1]/span[2]/span"
    And I assert that the text color of element with XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[1]/td[1]/span[2]/span" is "rgba(216, 31, 42, 1)"
    And I assert that I can see any element with text "Yes *" at XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[2]/td[1]/span[2]/span"
    And I assert that the text color of element with XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[2]/td[1]/span[2]/span" is "rgba(216, 31, 42, 1)"
    And I logout

    Examples:
      | user                |
      | test_lpe_supr       |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_inv        |
      | test_lpe_snrinv     |

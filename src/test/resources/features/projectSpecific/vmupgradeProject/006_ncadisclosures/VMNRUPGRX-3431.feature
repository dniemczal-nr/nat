#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3431 -Dheadless=false

@VMNRUPGRX-3431
@ncadisclosures_regression
@ncadisclosures_regression_set_07
@full_regression
  
Feature: [VMNRUPGRX-3431] - Able to find similar Country of Nationalities 1,2 and 3 for the customer in DB, but unable to validate with similar country of nationalities in Disclosure and as per the doc

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Disclosure on Specific Cas
    #Creating case and linking customer
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14AML_SA_CreateCaseOneClickEIM_Toolbar_Item_1684_button20']"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click element by id: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I execute the following query and get a customer id
    |SELECT c.CUSTOMER_source_ref_ID FROM CUSTOMERS c WHERE c.customer_type_code = 'P'|
    And I get the customer's nationalities using the known customer id
    And I enter remembered customer id value into field with id "VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"
    And I click button with label: "Search"
    And I click on element with XPath: "//a[starts-with(@title, 'Select Customer')]"
    And I hove over Key Actions button
    #Creating disclosure
    Then I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    # In disclosure report screen
    And I click on element with XPath: "//a[contains(text(), 'Main Party')]"
    And I remember value at "//*[@id='DISC_Disc_EditMainSubjectPersonal__NATIONALITY1']" and store it as "customerNationality1"
    And I remember value at "//*[@id='DISC_Disc_EditMainSubjectPersonal__NATIONALITY2']" and store it as "customerNationality2"
    And I remember value at "//*[@id='DISC_Disc_EditMainSubjectPersonal__NATIONALITY3']" and store it as "customerNationality3"
    Then I assert that "nationality1" equals "customerNationality1"
    Then I assert that "nationality2" equals "customerNationality2"
    Then I assert that "nationality3" equals "customerNationality3"
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |

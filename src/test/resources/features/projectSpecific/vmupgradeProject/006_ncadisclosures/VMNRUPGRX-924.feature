#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-924 -Dheadless=false

@VMNRUPGRX-924
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-924] - Disclosures in Customer Details screen->8.2 Content: Disclosures

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed or not displayed in Disclosure table
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I wait for end of the processing
    And I wait for end of the processing
    Then I assert table with name "VMEIM_ListCustomersMatching_interactiveListTable" has at least one row
    And I click the column with class "NUM_CASES" in table "VMEIM_ListCustomersMatching_interactiveListTable" and ensure it is sorted in descending order
    And I select the first available Customer on Customers Page
    And I click element by id: "DISC__CustomerDisclosurestab"
    And I get table with name "DISC__CustomerDisclosures_listTable" and check if provided columns exists
      | Disclosure ID     |
      | Date Created      |
      | Created By        |
      | Date Last Updated |
      | Last Updated By   |
      | Disclosure Status |
      | SAR ID            |
      | Assigned To       |
      | Filing Type       |
      | Disclosure Type   |
    And I logout

    Examples:
      | user         |
      | test_lpe_mgr |

   #Negative testing for VMNRUPGRX-924
  Scenario Outline: Create Case with customer
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I assert that no element with ID: "DISC_VM_CaseDiscContent_listTable" is present
    And I logout

    Examples:
      | user         |
      | test_lpe_mgr |

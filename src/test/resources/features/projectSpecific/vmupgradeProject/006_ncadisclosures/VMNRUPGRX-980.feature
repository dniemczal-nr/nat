#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-980 -Dheadless=false

@VMNRUPGRX-980
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-980] - Disclosures in Customer Details screen -> 8.1 Overview: Disclosures

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if expected fields are present in Disclosures tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "Corporate" and category "Connected Party"
    And I wait here for: "5" seconds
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
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "Personal" and category "Connected Party"
    And I wait here for: "5" seconds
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
      | user               |
      | test_lpe_inv       |
      | test_lpe_mgr       |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech |
      | test_lpe_supr      |
      | test_lpe_snrinv    |

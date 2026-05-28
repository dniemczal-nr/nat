#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-970 -Dheadless=false

@VMNRUPGRX-970
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-970] - Disclosure 9 Disclosures in Customer Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer with Customer ID: "%NOHVM_AML_20160301_CUST_001_REF%" on Customers Page
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Disclosures"
    And I wait for end of the processing
    Then I assert that I can see any element with text "Disclosure ID"
    And I assert that I can see any element with text "Date Created"
    And I assert that I can see any element with text "Created By"
    And I assert that I can see any element with text "Date Last Updated"
    And I assert that I can see any element with text "Last Updated By"
    And I assert that I can see any element with text "Disclosure Status"
    And I assert that I can see any element with text "SAR ID"
    And I assert that I can see any element with text "Assigned To"
    And I assert that I can see any element with text "Filing Type"
    And I assert that I can see any element with text "Disclosure Type"
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |

#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-894 -Dheadless=false

@VMNRUPGRX-894
@ncadisclosures_regression
@full_regression

@mk_testing
Feature: [VMNRUPGRX-894] - Group Work: Disclosures Home: My Disclosures Pending Approval

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    #Status Pending Approval
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value            |
      | Created Date From | 01/01/2015       |
      | Disclosure Type   | PoCA             |
      | Disclosure Status | Pending Approval |
      | Org Unit          | Virgin Money UK  |
    And I get table with name "DISC_VM_SearchDisclosuresSearchDisclosuresMatching_1_listTable" and check if provided columns exists
      | Disclosure ID     |
      | Date Created      |
      | Created By        |
      | Date Last Updated |
      | Last Updated By   |
      | Case ID           |
      | Case Name         |
      | Disclosure Status |
      | SAR ID            |
      | Assigned To       |
      | Filing Type       |
      | Disclosure Type   |
      | Action            |
    And I assert that all links for Pending Approval are on All Disclosures page
    And I logout

    Examples:
      | user           |
      | test_live_supr |
      | test_lpe_supr  |
#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-965 -Dheadless=false

@VMNRUPGRX-965
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-965] - Case Details - Content - Disclosures

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    #Status Rework Required
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
      | Disclosure Status | New        |
    And I select the first available case on All Disclosures Page
    And I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnContent4"
    And I get table with name "DISC_VM_CaseDiscContent_listTable" and check if provided columns exists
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
      | View - Preview    |
      | Action            |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |

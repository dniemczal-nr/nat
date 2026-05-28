#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-967 -Dheadless=false

@VMNRUPGRX-967
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-967] - Account Balance varies in two different screens and not displaying as expected in Disclosure screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed and not displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I click the column with class "ASSOC_NAME_ID" in table "VMEIM_ListAssociatedPartiesMatching_interactiveListTable" and ensure it is sorted in descending order
    And I select the first available Associated Party on Associated Parties Page
    And I click element by id: "DISC__AssocPartyDisclosures_1tab"
    And I get table with name "DISC__AssocPartyDisclosures_1_listTable" and check if provided columns exists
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

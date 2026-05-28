#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-971 -Dheadless=false

@VMNRUPGRX-971
@ncadisclosures_regression2
@ncadisclosures_regression_set_03
@full_regression

Feature: [VMNRUPGRX-971] - Subjects - Associated Parties - Details - Content - Disclosures

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    #Status Rework Required
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I click element by id: "DISC__AssocPartyDisclosures_1tab"
    And I click element by id: "EIM_AssociatedPartySummary_Contenttab"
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
      | test_lpe_inv |

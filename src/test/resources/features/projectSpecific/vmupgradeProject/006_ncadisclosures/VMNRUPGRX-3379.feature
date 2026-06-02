#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3379 -Dheadless=false

@VMNRUPGRX-3379
@ncadisclosures_regression
@ncadisclosures_regression_set_07
@full_regression

Feature: [VMNRUPGRX-3379] - Disclosure Step 5 Defense section is displaying for the validated disclosure.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Type   | PoCA            |
      | Defence Requested | Yes             |
      | Org Unit          | Virgin Money UK |
    And I select the first available case to edit on All Disclosures Page
    Then I assert that I can see any element with text "Step 5 : Defence"
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |

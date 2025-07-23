#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-889 -Dheadless=false

@VMNRUPGRX-889
@ncadisclosures_regression
@full_regression

@mk_testing
Feature: [VMNRUPGRX-889] - Disable button Criminal Terrorist Property if Report Type has not been selected

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed and not displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value      |
      | Created Date From | 01/01/2015 |
      | Disclosure Type   | PoCA       |
      | Defence Requested | No         |
    And I select the first available case to see audit log on All Disclosures Page
    And I assert that I can see any element with text "Performed By"
    And I assert that I can see any element with text "Performed Between"
    And I assert that I can see any element with text "Action"
    And I assert that button with label "Search" is present on Common NetReveal screen
    And I assert that button with label "Cancel" is present on Common NetReveal screen
    And I assert that button with label "Clear" is present on Common NetReveal screen
    And I enter value: "01/01/2015" to text field with Id: "DISC_AuditLogSearch__DISC_AuditLogsSearch_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I click element by id: "sort3804_ClearButton"
    And I get table with name "DISC_AuditLogSearchResults_listTable" and check if provided columns exists
      | Date         |
      | Action       |
      | Performed By |
      | From Status  |
      | To Status    |
      | Comment      |
      | Reason       |
    And I get table with name "DISC_AuditLogSearchResults_listTable" and store in TABLE_CONTENT
    And I extract and verify the presence of values in the table
      | field       | value                 |
      | Action      | Create NCA Disclosure |
      | From Status | Under Investigation   |
      | To Status   | New                   |
      | Reason      | Disclosure Required   |
    And I logout

    Examples:
      | user         |
      | test_lpe_mgr |
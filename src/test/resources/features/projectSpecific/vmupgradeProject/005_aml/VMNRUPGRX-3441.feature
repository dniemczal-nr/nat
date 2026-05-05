#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3441" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3441
@aml_regression
@aml_regression_set_02
@full_regression

Feature: [VMNRUPGRX-3441] - Able to see duplicate alerts, when added more than 1 account of different customers under Entities, Account section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify existence of duplicates at All Alert section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Active/Inactive      | Active                    |
      | Type/Sub-Type        | AML - Suspicious Activity |
    And I click button with label: "Search"
    And I will remember First Available Alert Id on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I wait here for: "10" seconds
    And I click on element with XPath: "//th[contains(@class,'check') and contains(.,'Select All')]"
    And I link Account To current Alert on Accounts Page (Mass Action)
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    Then I assert there are no duplicate remembered alerts in the All Alerts results

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

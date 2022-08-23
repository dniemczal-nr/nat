@SNBV8
@Sprint1
@SNBV8_391

Feature: WLM S&P Screen Changes

  Background:
    Given I open NetReveal Environment

  Scenario: Changing field text name Section 8.2 Listing all Associated Parties
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I wait here for: "5" seconds
#    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I click element by id: "menu-item_back_office_path"
    And I click element by id: "menu-item_back_office_path_menu-item_subjects_path"
    And I click element by id: "menu-item_back_office_path_menu-item_subjects_path_menu-item_associated_parties_path"
    And I enter value: "% %" to text field with Id: "EIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    Then I see value: "Client ID" in text field: "Client ID"
    And I do not see field: "Tax Number"
    And I see value: "Client ID" in field: "DataTables_sort_wrapper"
    And I do not see field: "Tax Number"
    And I see value: "Unified National Number" in field: "DataTables_sort_wrapper"
    And I do not see field: "Registration Number"

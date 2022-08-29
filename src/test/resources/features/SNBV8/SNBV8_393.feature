@SNBV8
@Sprint1
@SNBV8_393
Feature: WLM S&P Screen Changes


  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I enter value: "% %" to text field with Id: "EIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click element by id: "EIM_SearchAssocPartyAttributesPartition"

  @SNBV8_393a
  Scenario: Changing field text name Section 8.6 Viewing Associated Party Details-Corporate
    And I select value: "Corporate" from dropdown list with name: "PARTY_TYPE_CODE"
    And I click button with label: "Search"
    And I select the first available Associated Party on Associated Parties Page
    And I click element by id: "popup_null__EIM_AssocPartyTAXNumber__EIM_AssociatedPartyTax_Edit"
    Then I see value: "Client ID" in text field: "Client ID"
    And I do not see field: "Tax Number"
    And I see value: "Unified National Number" in text field: "Unified National Number"
    And I do not see field: "Registration Number"

  @SNBV8_393b
  Scenario: Changing field text name Section 8.6 Viewing Associated Party Details-Personal
    And I select value: "Personal" from dropdown list with name: "PARTY_TYPE_CODE"
    And I click button with label: "Search"
    #And I select first checkbox on Alert Details Page
    And I select the first available Associated Party on Associated Parties Page
    And I click element by id: "popup_null__EIM_AssocPartyTAXNumber__EIM_AssociatedPartyTax_Edit"
    Then I see value: "Client ID" in text field: "Client ID"
    And I do not see field: "Tax Number"
    And I see value: "Unified National Number" in text field: "Unified National Number"
    And I do not see field: "Registration Number"

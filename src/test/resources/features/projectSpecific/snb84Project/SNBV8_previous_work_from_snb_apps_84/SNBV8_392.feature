#mvn clean verify -Dcucumber.filter.tags=@SNBV8_392 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_392

Feature: SNBV8-392 - WLM S&P Screen Changes - Adding Associated Parties

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I enter value: "% %" to text field with Id: "EIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_CreateAssociatedParty2"

  @SNBV8_392a
  Scenario: Changing field text name Section 8.2 Listing all Associated Parties / Personal
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_AddPersonalEIM_AssociatedParty_CreateAssociatedParty1_spanicon"
    Then I see value: "Client ID" in text field: "pairLeft captionspan_EIM_CreateAssociatedParty_TAX_Number"
    And I do not see field: "Tax Number"

  @SNBV8_392b
  Scenario: Changing field text name Section 8.2 Listing all Associated Parties / Corporate
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_AddCorporateEIM_AssociatedParty_CreateAssociatedParty2_spanicon"
    Then I see value: "Client ID" in field: "pairLeft captionspan_EIM_CreateAssociatedParty_TAX_Number"
    And I do not see field: "Tax Number"
    And I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CreateAssociatedParty_RegistrationNo"
    And I do not see field: "Registration Number"
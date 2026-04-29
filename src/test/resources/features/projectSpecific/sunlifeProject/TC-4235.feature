#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4235
@SunlifeRegression

Feature: Validation of Test Cases for Rule 134612 - Field: str.transaction.startingActions.conductors.onBehalfOfs.entityDetails.beneficiariesOfTrust.address.postalZipCode

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 134612 - Field: str.transaction.startingActions.conductors.onBehalfOfs.entityDetails.beneficiariesOfTrust.address.postalZipCode
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260101105" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I click on Edit Transaction 2 linked to Disclosure
    And I click on Edit for Starting Action
    And I click on Edit for Conductor Info
    And I select value: "Trust" from dropdown list with name: "ENTITY_TYPE"
    And I click button with label: "Validate and Save"
    And I click on Behalf Info
    And I click on Edit for Behalf Info
    And I click on Edit Behalf Addresses
    And I select value: "Beneficiary of a trust other than a widely held or publicly traded trust" from dropdown list with name: "ADDRESS_TYPE"
    And I enter value: "Lorem ipsum dolor sit" to text field: "POSTAL_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

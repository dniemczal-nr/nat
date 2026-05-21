#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4135
@SunlifeRegression

Feature: Validation of Test Cases for Rule 132621 - Field: str.transaction.startingActions.conductors.entityDetails.personsOwningUnitsOfTrust.extensionNumber

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 132621 - Field: str.transaction.startingActions.conductors.entityDetails.personsOwningUnitsOfTrust.extensionNumber
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260301237" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I click on Edit Transaction linked to Disclosure
    And I click on link with text: "Starting Action"
    And I click on Edit for Starting Action
    And I click on Edit for Conductor Entity Info
    And I select value: "Corporation" from dropdown list with name: "ENTITY_TYPE"
    And I enter value: "" to text field with ValueName: "ENTITY_TYPE_OTHER"
    And I click button with label: "Validate and Save"
    And I click on Edit Conductor Addresses
    And I select value: "Person who directly or indirectly owns 25% or more of the shares of corporation" from dropdown list with name: "ADDRESS_TYPE"
    And I enter value "<value>" to element with XPath: "//form[@name='DSTR_Subject_Address_Pop_editForm']//input[@name='phone_extension']"
    And I click button with label: "Save"
    Then I see warning containing message: "DSTRWRN132 - 'Extension' but it does not contain up to 10 numbers, dashes, commas, periods, spaces or round brackets."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |   value              |
      | admin       | 11111111111111111111 |
      | admin       | !@#$%^&*()           |

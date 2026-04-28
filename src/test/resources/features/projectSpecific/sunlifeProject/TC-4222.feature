#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4222
@SunlifeRegression

Feature: Validation of Test Cases for Rule 133541 - Field: str.transaction.startingActions.conductors.onBehalfOfs.entityDetails.address.unstructured

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 133541 - Field: str.transaction.startingActions.conductors.onBehalfOfs.entityDetails.address.unstructured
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
    And I click on Behalf Info
    And I click on Edit for Behalf Info
    And I enter value: "" to text field: "OB_HOUSE_NUM"
    And I enter value: "" to text field: "OB_STREET_ADDRESS"
    And I enter value: "" to text field: "OB_UNIT_NUM"
    And I enter value: "" to text field: "OB_CITY"
    And I enter value: "" to text field: "OB_DISTRICT"
    And I enter value: "" to text field: "OB_PROVINCE_STATE_NAME"
    And I enter value: "" to text field: "OB_SUB_PROVINCE"
    And I enter value: "" to text field: "OB_POSTAL_CODE"
    And I enter value: "Lorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean ma" to text field: "OB_UNSTRUCTURED_ADDRESS"
    And I click button with label: "Validate & Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

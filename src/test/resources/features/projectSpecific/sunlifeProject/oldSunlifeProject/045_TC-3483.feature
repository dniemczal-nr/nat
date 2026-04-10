#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3483
@SunlifeRegression

Feature: Validate that Rule 135831 - Field: str.transaction.completingActions.beneficiaries.entityDetails.address.unstructured
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validate that Rule 135831 is triggered when Unstructured address details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260301236" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I click on Edit Transaction linked to Disclosure
    And I click on Completing Action
    And I click on Edit for Completing Action
    And I click on Edit for Beneficiary Info
    And I enter value: "" to text field: "UNIT_NUM"
    And I enter value: "" to text field: "HOUSE_NUM"
    And I enter value: "" to text field: "STREET_ADDRESS"
    And I enter value: "" to text field: "CITY"
    And I select value: "" from dropdown list with name: "PROVINCE_STATE_CODE"
    And I enter value: "" to text field: "PROVINCE_STATE_NAME"
    And I enter value: "" to text field: "DISTRICT"
    And I enter value: "" to text field: "SUB_PROVINCE"
    And I enter value: "xyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefg" to text field: "UNSTRUCTURED_ADDRESS"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |
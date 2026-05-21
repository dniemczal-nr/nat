#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4007
@SunlifeRegression
@3rdbatch

Feature: Validation of Test Cases for Rule 135032 - Field: str.transaction.completingActions.details.dispositionOther

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135032 - Field: str.transaction.completingActions.details.dispositionOther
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
    And I click on link with text: "Completing Action"
    And I click on Edit for Completing Action
    And I select value: "Other" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    And I enter value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qua" to text field: "TYPE_OF_FUNDS_OTHER"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10027 - If 'Other', please specify exceeds maximum length of 200."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

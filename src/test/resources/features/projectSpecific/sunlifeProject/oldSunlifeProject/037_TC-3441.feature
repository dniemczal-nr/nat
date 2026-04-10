#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3441
@SunlifeRegression

Feature: Validation of Test Cases for Rule 135340 - Field: str.transaction.completingActions.details.involvementIndicator
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135340 - Field: str.transaction.completingActions.details.involvementIndicator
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
    And I select value: "No" from dropdown list with name: "SOURCE_INFO_OBTAINED"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |
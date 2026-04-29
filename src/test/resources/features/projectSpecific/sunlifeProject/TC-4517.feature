#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@WIP
@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4517
@SunlifeRegression

Feature: Validation of Test Cases for Rule 130774 - Field: str.transaction.startingActions.details.referenceNumber
# ON HOLD - NO ISSUE: This field is non-editable populated with correct values only. Deferred creation of script.
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 130774 - Field: str.transaction.startingActions.details.referenceNumber
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260101105" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I click on Edit Transaction 2 linked to Disclosure
    And I click on Edit for Starting Action
    And I enter value: "Lorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean ma" to text field: "REF_NUMBER"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

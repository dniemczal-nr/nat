#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4010
@SunlifeRegression
@PK_Test

Feature: Validation of Test Cases for Rule 135150 - Field: str.transaction.completingActions.details.referenceNumberOtherRelatedNumber

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135150 - Field: str.transaction.completingActions.details.referenceNumberOtherRelatedNumber
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    And I click on edit disclosure action button related to case id: "C260101115" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I wait for end of the processing
    And I click on Edit Transaction 4 linked to Disclosure
    And I click on link with text: "Completing Action"
    And I click on Edit for Completing Action
    And I select value: "Personal" from dropdown list with name: "ACT_ACCOUNT_TYPE"
    And I select value: "Other" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "Lorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean ma" to text field: "REF_NUMBER_OTHER"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I wait here for: "5" seconds
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

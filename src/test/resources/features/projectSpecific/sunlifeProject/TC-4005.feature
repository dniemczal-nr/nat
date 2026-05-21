#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4005
@SunlifeRegression
@PK_Test

Feature: Validation of Test Cases for Rule 135041 - Field: str.transaction.completingActions.details.amount

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135041 - Field: str.transaction.completingActions.details.amount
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
    And I enter value: "!@#$%^&*()" to text field with ValueName: "AMOUNT"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I see warning containing message: "DSTRWRN463 - Value is not in the correct format - 17 digits (max) [.] 10 digits (max)."
    And I wait here for: "5" seconds
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

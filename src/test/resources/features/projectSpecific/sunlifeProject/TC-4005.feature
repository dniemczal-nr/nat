#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4005
@SunlifeRegression
@3rdbatch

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
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260301237" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I click on Edit Transaction linked to Disclosure
    And I click on link with text: "Completing Action"
    And I click on Edit for Other Completing Action
    And I enter value: "<value>" to text field with ValueName: "AMOUNT"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN463 - Value is not in the correct format - 17 digits (max) [.] 10 digits (max)."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

   # Description: Reject this report if the user provided an amount that is not the correct format: - 17 digits (max), decimal separator and 10 digits (max). - If a decimal separator is used, one digit before and two decimal places must be provided.

    Examples:
      | user        |             value       |
      | admin       | 123456789012345678.99   |
      | admin       | 12345678901234567890.12 |
      | admin       | 1.123                   |
#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3963
@SunlifeRegression
@PK_Test

Feature: Validation of Test Cases for Rule 135840 - Field: str.transaction.completingActions.beneficiaries.entityDetails.telephoneNumber

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135840 - Field: str.transaction.completingActions.beneficiaries.entityDetails.telephoneNumber
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260101103" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I wait for end of the processing
    And I click on Edit Transaction 4 linked to Disclosure
    And I click on link with text: "Completing Action"
    And I click on Edit for Completing Action
    And I click on Edit for Beneficiary Info
    And I enter value: "!@#$%^&*()" to text field: "PHONE_NUM"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I see warning containing message: "WRN7214 - Telephone Number must be no more than 20 characters and only numbers, dashes, commas, periods, spaces or round brackets are allowed"
    And I wait here for: "5" seconds
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage
    #This test once failed and after that was ran once more and re-ran itself after successfully passed, needs to be reviewed in case of future failure

    Examples:
      | user        |
      | admin       |

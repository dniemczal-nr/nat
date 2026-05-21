#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3955
@SunlifeRegression
@PK_Test

Feature: Validation of Test Cases for Rule 136030 - Field: str.transaction.completingActions.beneficiaries.entityDetails.authorizedPersons.otherNameInitial

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 136030 - Field: str.transaction.completingActions.beneficiaries.entityDetails.authorizedPersons.otherNameInitial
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
    #Edit Beneficiary Details
    And I click on Edit for Beneficiary Info
    And I click on link with text: "Authorized Person"
    #Click on Authorized Person Edit Button
    And I click on Edit for Authorized Person in Complete Action
    And I enter value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma" to text field: "AP_INITIALS"
    And I click button with label: "Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I see warning containing message: "CFG-10027 - Initials exceeds maximum length of 100."
    And I wait here for: "5" seconds
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

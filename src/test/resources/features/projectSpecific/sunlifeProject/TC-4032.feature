#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4032
@SunlifeRegression
@1stbatch

Feature: Validation of Test Cases for Rule 131642 - Field: str.transaction.startingActions.conductors.entityDetails.address.provinceStateName

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 131642 - Field: str.transaction.startingActions.conductors.entityDetails.address.provinceStateName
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
    And I click on link with text: "Starting Action"
    And I click on Edit for Starting Action
    And I click on Edit for Conductor Entity Info
    And I enter value: "Loooooooooooooooooooooorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean maaaaasaaaaa" to text field with ValueName: "PROVINCE_STATE_NAME"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

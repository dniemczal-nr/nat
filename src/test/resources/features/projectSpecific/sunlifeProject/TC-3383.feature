#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@WIP
@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3383
@SunlifeRegression

Feature: Validation of Test Cases for Rule 135411 - Field: str.transaction.completingActions.involvements.details.identifyingNumber
# ON HOLD - ISSUE: error message DSTRWRN01004 - DSTRWRN01004
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135411 - Field: str.transaction.completingActions.involvements.details.identifyingNumber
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
    And I click on Edit for Involvement
    And I enter value: "4553975418496906291485213734508692889681323589903665174304278957632182125231984087274068393275" to text field: "IDENTITY_NUM"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

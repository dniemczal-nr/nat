#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@WIP
@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3368
@SunlifeRegression

Feature: Validation for Rule 135940 - Field: str.transaction.completingActions.beneficiaries.entityDetails.registrationIncorporationIndicator
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation for Rule 135940 - Field: str.transaction.completingActions.beneficiaries.entityDetails.registrationIncorporationIndicator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260101136" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I click on Edit Transaction 3 linked to Disclosure
    And I click on Completing Action
    And I click on Edit for Completing Action
    And I click on Edit for Beneficiary Info
    And I select value: "" from dropdown list with name: "ENTITY_REG_CORP"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |
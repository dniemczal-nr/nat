#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4223
@SunlifeRegression

Feature: Validation of Test Cases for Rule 133740 - Field: str.transaction.startingActions.conductors.onBehalfOfs.entityDetails.authorizedPersons.givenName

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 133740 - Field: str.transaction.startingActions.conductors.onBehalfOfs.entityDetails.authorizedPersons.givenName
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260101105" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I click on Edit Transaction 2 linked to Disclosure
    And I click on Edit for Starting Action
    And I click on Edit for Conductor Info Entity
    And I click on Authorized Person
    And I click button with label: "Add Authorized Person"
    And I enter value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma" to text field: "AP_GIVEN_NAME"
    And I click on Add Authorized Person
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

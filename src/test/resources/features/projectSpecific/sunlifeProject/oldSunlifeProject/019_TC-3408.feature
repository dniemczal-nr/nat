#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3408
@SunlifeRegression

Feature: Validation of Test Cases for Rule 130100 - Field: str.detailsOfSuspicion.descriptionOfSuspiciousActivity

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of value 130100 for DESCRIPTION_COMPLETED in Description of Suspicious Activity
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
    And I click on link with text: "General Information"
    And I select value: "" from dropdown list with name: "MINISTERIAL_DIRECTIVE"
    And I click button with label: "Validate and Save"
    And I click on link with text: "Description of Suspicious Activity"
    And I enter value: "" to text field with ValueName: "DESCRIPTION_COMPLETED"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN1002 - This field cannot be empty if Ministerial Directive is also empty"
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user    |
      | admin   |
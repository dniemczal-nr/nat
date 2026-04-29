#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@WIP
@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3919
@SunlifeRegression

Feature: Validation of Test Cases for Rule 130052 - Field: str.reportDetails.reportingEntityContactId
# ON HOLD - ISSUE: The field is dropdown, the automatic test cannot be performed
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 130052 - Field: str.reportDetails.reportingEntityContactId
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260101105" on Fintrac STR Home Page
    And I click on link with text: "General Information"
    And I enter value: "!@#$%^&*()" to text field: "REPORTING_LOCATION_CONTACT_ID"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN217 - Contact ID must not exceed 100 characters and must only contain alphanumeric characters and '-' or '_'"
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

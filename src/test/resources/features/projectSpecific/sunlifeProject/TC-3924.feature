#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@WIP
@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3924
@SunlifeRegression

Feature: Validation of Test Cases for Rule 130040 - Field: str.reportDetails.reportingEntityReportReference
# ON HOLD - ISSUE: The field should be set mandatory, the automatic test cannot be performed
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 130040 - Field: str.reportDetails.reportingEntityReportReference
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260101105" on Fintrac STR Home Page
    And I click on link with text: "General Information"
    And I clear input text field with name: "REPORTING_ENTITY_ID_REF_NUM"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

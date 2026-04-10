#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3417
@SunlifeRegression

Feature: Validation of Test Cases for Rule 130041 - Field: str.reportDetails.reportingEntityReportReference

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of value 130041 for REPORTING_ENTITY_ID_REF_NUM in General Information
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260301237" on Fintrac STR Home Page
    And I click on link with text: "General Information"
    And I enter value: "<value>" to text field with ValueName: "REPORTING_ENTITY_ID_REF_NUM"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        | value   |
      | admin       |C260301237----------------------------------------_____________________________________________----|
      | admin       |_|
#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3961
@SunlifeRegression

Feature: Validation of Test Cases for Rule 135992 - Field: str.transaction.completingActions.beneficiaries.entityDetails.registrationsIncorporations.jurisdictionOfIssueProvinceStateName

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135992 - Field: str.transaction.completingActions.beneficiaries.entityDetails.registrationsIncorporations.jurisdictionOfIssueProvinceStateName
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
    And I wait here for: "15" seconds
    And I click on element with XPath: "//tr [contains (@id, 'OPE_SLCSI04_SLF0200038')] /td[contains (@class,' EDIT_IMG_SRC')]/a"
    And I click on link with text: "Completing Action"
    And I click on Edit for Completing Action
    And I click on element with XPath: "//td [contains (@class, 'cell_DSTR_Edit_Conductor_1')] /a"
    And I click on element with XPath: "//span [contains (@id, 'DSTR_Subject_Identifier_BeneDSTR_Add_New_Identifier_11_spanicon')]"
    And I select value: "Annual report" from dropdown list with name: "IDENTIFIER_TYPE"
    And I enter value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma" to text field: "ISSUE_STATE_NAME"
    #Clicking on Add new identifier button - couldn't be done with button label
    And I click on element with XPath: "//span [contains (@id, 'DSTR_Subject_Identifier_Pop_BeneDSTR_AddSubject_Identifier_10_spanicon')]"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I see warning containing message: "CFG-10027 - State Name exceeds maximum length of 100."
    And I wait here for: "5" seconds
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

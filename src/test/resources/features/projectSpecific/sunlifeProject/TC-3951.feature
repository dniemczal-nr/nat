#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3951
@SunlifeRegression

Feature: Validation of Test Cases for Rule 135831 - Field: str.transaction.completingActions.beneficiaries.entityDetails.address.unstructured

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135831 - Field: str.transaction.completingActions.beneficiaries.entityDetails.address.unstructured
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
    And I clear input text field with name: "HOUSE_NUM"
    And I clear input text field with name: "STREET_ADDRESS"
    And I clear input text field with name: "CITY"
    And I clear input text field with name: "POSTAL_CODE"
    And I select value: "No" from dropdown list with name: "ENTITY_REG_CORP"
    And I click button with label: "Validate and Save"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I clear input text field with name: "UNSTRUCTURED_ADDRESS"
    And I enter value: "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" to text field: "UNSTRUCTURED_ADDRESS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    And I see warning containing message: "CFG-10027 - Unstructured Address Details exceeds maximum length of 500."
    #Not sure if its 10027 or 10028 because of the length but the message is correct. Please check and update if needed.
    And I wait here for: "5" seconds
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

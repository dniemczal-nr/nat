#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3850
@SunlifeRegression

Feature: Validation of Test Cases for Rule 135032 - Field: str.transaction.completingActions.details.dispositionOther

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of value 135032 for DISPOSITION_DETAILS in Transaction Information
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
    And I click on link with text: "Transaction Information"
    And I click on element with XPath: "//tr [contains(@id, 'OPE_POL_INDIA04_TD25')]/td[contains(@class,' EDIT_IMG_SRC')]/a"
    And I click on element with XPath: "//*[@id='DSTR_Txn_CompletActiontab']"
    And I click on element with XPath: "//tr [contains(@id, 'DSTR_Txn_CompletAction')]/td[contains(@class,'cell_DSTR_Edit_Txn_CompleteAction')]/a"
    And I select value: "Other" from dropdown list with name: "DISPOSITION_DETAILS"
    And I enter value: "111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111" to text field with ValueName: "TYPE_OF_FUNDS_OTHER"
    And I click button with label: "Validate and Save"
    And I see warning containing message: "DSTRWRN1079 - Please Specify only if Method of Transaction is selected as Other"
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user    |
      | admin   |
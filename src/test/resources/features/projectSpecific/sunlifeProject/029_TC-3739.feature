#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3739
@SunlifeRegression

Feature: Validation of Test Cases for Rule 135921 - Field: str.transaction.completingActions.beneficiaries.entityDetails.identifications.jurisdictionOfIssueProvinceStateName

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of value 135921 for PROVINCE_STATE_NAME in Transaction Information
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
    And I click on link with text: "Transaction Information"
    And I click on element with XPath: "//tr [contains(@id, 'OPE_POL_INDIA04_TD25')]/td[contains(@class,' EDIT_IMG_SRC')]/a"
    And I click on element with XPath: "//*[@id='DSTR_Txn_CompletActiontab']"
    And I click on element with XPath: "//tr [contains(@id, 'DSTR_Txn_CompletAction')]/td[contains(@class,'cell_DSTR_Edit_Txn_CompleteAction')]/a"
    And I click on element with XPath: "//tr[contains(@id,'DSTR_SA_Add_Beneficiary')]//a[.//img[contains(@src,'edit')]]"
    And I enter value: "<value>" to text field with ValueName: "PROVINCE_STATE_NAME"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10027 - State Name exceeds maximum length of 100."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user    | value                             |
      | admin   | State Name AAAAAAAAAAAAAAAAAAAAAAAaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaAAAAAAAAAAAAaaaddffrAAA |
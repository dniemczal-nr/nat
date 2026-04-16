#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4031
@SunlifeRegression

Feature: Validation of Test Cases for Rule 131642 - Field: str.transaction.startingActions.conductors.entityDetails.address.provinceStateName

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 131642 - Field: str.transaction.startingActions.conductors.entityDetails.address.provinceStateName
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
    And I click on element with XPath: "//a[@id='DSTR_TxnStartActionListtab']"
    And I click on element with XPath: "//table[@id='DSTR_TxnStartActionList_listTable']//tr[.//td[normalize-space()='3683']]//td[contains(@class,'cell_DSTR_Edit_Txn_StartAction')]//a"
    And I click on element with XPath: "//table[@id='DSTR_SA_Add_Conductor_Info_listTable']//tr[.//td[normalize-space()='1613']]//td[contains(@class,'cell_DSTR_Edit_Conductor')]//a"
    And I enter value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean ma" to text field with ValueName: "PROVINCE_STATE_NAME"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10027 - State Name exceeds maximum length of 100."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

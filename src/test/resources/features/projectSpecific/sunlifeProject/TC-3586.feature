#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3586
@SunlifeRegression

Feature: Validation of Test Cases for Rule 135330 - Field: str.transaction.completingActions.details.accountStatusAtTimeOfTransaction

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of value 135330 for ACCOUNT_STATUS in Transaction Information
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
    And I select value: "<value1>" from dropdown list with name: "DISPOSITION_DETAILS"
    And I click button with label: "Validate and Save"
    And I select value: "<value2>" from dropdown list with name: "ACCOUNT_STATUS"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "DSTRWRN1023 - This field cannot have a value and have Direction selected Purchase of jewellery, Purchase precious metals, Holding funds, or Purchase of precious Stones"
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user    | value1                                                   | value2   |
      | admin   | Purchase of jewellery                                    | Active   |
      | admin   | Purchase of jewellery                                    | Closed   |
      | admin   | Purchase of jewellery                                    | Dormant  |
      | admin   | Purchase of jewellery                                    | Inactive |
      | admin   | Purchase of precious metals                                 | Active   |
      | admin   | Purchase of precious metals                                 | Closed   |
      | admin   | Purchase of precious metals                                 | Dormant  |
      | admin   | Purchase of precious metals                                 | Inactive |
      | admin   | Holding funds                                            | Active   |
      | admin   | Holding funds                                            | Closed   |
      | admin   | Holding funds                                            | Dormant  |
      | admin   | Holding funds                                            | Inactive |
      | admin   | Purchase of precious stones                              | Active   |
      | admin   | Purchase of precious stones                              | Closed   |
      | admin   | Purchase of precious stones                              | Dormant  |
      | admin   | Purchase of precious stones                              | Inactive |
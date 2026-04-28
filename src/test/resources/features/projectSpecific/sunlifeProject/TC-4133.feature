#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_4133
@SunlifeRegression

Feature: Validation of Test Cases for Rule 132601 - Field: str.transaction.startingActions.conductors.entityDetails.personsOwningUnitsOfTrust.address.unstructured

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 132601 - Field: str.transaction.startingActions.conductors.entityDetails.personsOwningUnitsOfTrust.address.unstructured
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
    And I click on Edit Transaction linked to Disclosure
    And I click on link with text: "Starting Action"
    And I click on Edit for Starting Action
    And I click on Edit for Conductor Entity Info
    And I select value: "Corporation" from dropdown list with name: "ENTITY_TYPE"
    And I enter value: "" to text field with ValueName: "ENTITY_TYPE_OTHER"
    And I click button with label: "Validate and Save"
    And I click on Edit Conductor Addresses
    And I select value: "Person who directly or indirectly owns 25% or more of the shares of corporation" from dropdown list with name: "ADDRESS_TYPE"
    And I enter value "" to element with XPath: "//div[@id='screenPopupContainer']//input[@name='UNIT_NUM']"
    And I enter value "" to element with XPath: "//div[@id='screenPopupContainer']//input[@name='DISTRICT']"
    And I enter value "" to element with XPath: "//input[@id='DSTR_Subject_Address_Pop_edit__DSTR_DC_Sub_province_and_or_sub_locality_1']"
    And I enter value "" to element with XPath: "//input[@id='DSTR_Subject_Address_Pop_edit__DSTR_DC_Street_address_1']"
    And I select value: "" from dropdown list with name: "PROVINCE_STATE_CODE"
    And I enter value "" to element with XPath: "//div[@id='screenPopupContainer']//input[@name='HOUSE_NUM']"
    And I enter value "" to element with XPath: "//div[@id='screenPopupContainer']//input[@name='CITY']"
    And I enter value "" to element with XPath: "//div[@id='screenPopupContainer']//input[@name='PROVINCE_STATE_NAME']"
    And I enter value "" to element with XPath: "//div[@id='screenPopupContainer']//input[@name='POSTAL_CODE']"
    And I enter value "Looooooooooooooooooorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean maLorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean maLorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean maLorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean maLorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean maLorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean maLorem ipsum dolor sit ametAenean commodo ligula eget dolor. Aenean ma" to element with XPath: "//div[@id='screenPopupContainer']//input[@name='UNSTRUCTURED_ADDRESS']"
    And I click button with label: "Save"
    Then I see warning containing message: "CFG-10027 - Unstructured Addr exceeds maximum length of 500."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@WIP
@NetReveal
@NetRevealSanity
@NetRevealLogin
@TC_3949
@SunlifeRegression

Feature: Validation of Test Cases for Rule 135731 - Field: str.transaction.completingActions.beneficiaries.entityDetails.address.unitNumber

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Validation of Test Cases for Rule 135731 - Field: str.transaction.completingActions.beneficiaries.entityDetails.address.unitNumber
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->FINTRAC STR Home"
    Then I assert that the title of the page contains: "STR Disclosures Home"
    When I click on next page button
    And I click on edit disclosure action button related to case id: "C260101105" on Fintrac STR Home Page
    And I click on link with text: "Transaction Information"
    And I click on Edit Transaction 2 linked to Disclosure
    And I click on Completing Action
    And I click on Edit for Completing Action
    And I click on Edit for Beneficiary Info
#    And I click element by id: "DSTR_Edit_Txn_Completed_Bene_Entity__DSTR_Entity_Apartment"
    And I enter value: "Lorem ipsum" to text field with ValueName: "UNIT_NUM"
#    And I enter value: "123" to text field: "UNIT_NUM"
#    And I enter value: "456" to text field: "HOUSE_NUM"
    And I click button with label: "Validate and Save"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below."
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user        |
      | admin       |

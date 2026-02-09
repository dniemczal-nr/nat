#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-883" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-883
@2.9_regression
@full_regression
@aml_regression

Feature: [VMNRUPGRX-883] 15.Maintenance Screens -> 15.5 Currencies

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Currencies screen and workflows
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->Currencies"
    And I click button with label: "Add Currency"
    Then I assert that field with id "VMEIM_Currency_Add__VMEIM_Currency_Code_Editable" is mandatory
    And I assert that field with id "VMEIM_Currency_Add__VMEIM_Currency_Desc" is mandatory
    And I assert that field with id "VMEIM_Currency_Add__VM_NCA" is mandatory
    And I assert that I can see any button with the following XPath "//*[@id='save']"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | N     | VM_NCA              |
      | Y     | VM_NCA              |
    When I enter value: "1234" to text field with Id: "VMEIM_Currency_Add__VMEIM_Currency_Code_Editable"
    And I enter value: "012345678901234567890123456789012345678901234567890" to text field with Id: "VMEIM_Currency_Add__VMEIM_Currency_Desc"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10027 - Description exceeds maximum length of 50."
    And I should see message: "CFG-10027 - Code exceeds maximum length of 3."
    And I should see message: "CFG-10021 - Used by NCA is mandatory."
    When I enter value: "123" to text field with Id: "VMEIM_Currency_Add__VMEIM_Currency_Code_Editable"
    And I enter value: "01234567890123456789012345678901234567890123456789" to text field with Id: "VMEIM_Currency_Add__VMEIM_Currency_Desc"
    And I select value: "N" from dropdown list with name: "VM_NCA"
    And I click button with label: "Submit"
    Then I see link with title: "Code: 123"
    When I click link with title: "Code: 123"
    Then I assert that I can see any element with the following texts
      | Code |
    And I assert that field with id "VMEIM_Currency_Edit__VMEIM_Currency_Desc" is mandatory
    And I assert that field with id "VMEIM_Currency_Edit__VM_NCA" is mandatory
    And I assert that I can see any button with the following XPath "//*[@id='save']"
    When I enter value: "012345678901234567890123456789012345678901234567890" to text field with Id: "VMEIM_Currency_Edit__VMEIM_Currency_Desc"
    And I select first value from dropdown list with id: "VMEIM_Currency_Edit__VM_NCA"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10027 - Description exceeds maximum length of 50."
    And I should see message: "CFG-10021 - Used by NCA is mandatory."
    When I enter value: "ABCDEF" to text field with Id: "VMEIM_Currency_Edit__VMEIM_Currency_Desc"
    And I select value: "N" from dropdown list with name: "VM_NCA"
    And I click button with label: "Submit"
    When I hover over element using xpath: "//tr[@id='VMEIM_Currency_Listrow0']//span[contains(@class,'cs-icon-info')]" and click element using xpath: "//tr[@id='VMEIM_Currency_Listrow0']//a[normalize-space(text())='Delete Currency']"
    Then I assert that I can see any element with the following texts
      | Code        |
      | Description |
      | Confirm     |
      | Delete      |
    When I click button with label: "Delete"
    Then I ensure that element with Xpath: "//*[@title='Code: 123']" is not present
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
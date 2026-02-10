#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-910" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-910
@2.9_regression
@full_regression
@aml_regression

Feature: [VMNRUPGRX-910] 15.Maintenance Screens -> 15.4 Countries

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Countries screen and workflows
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance->Countries"
    And I click button with label: "Add Country"
    Then I assert that field with id "VMEIM_Country_Add__VMEIM_Country_Code_Editable" is mandatory
    And I assert that field with id "VMEIM_Country_Add__VMEIM_Country_Name" is mandatory
    And I assert that field with id "VMEIM_Country_Add__REGION_CODE" is mandatory
    And I assert that field with id "VMEIM_Country_Add__VM_NCA" is mandatory
    And I assert that I can see any element with the following texts
      | ISO Code        |
      | Continent       |
      | Narcotic        |
      | OFAC            |
      | Crook Country   |
      | Suspicious      |
      | External Access |
    And I assert that I can see any button with the following XPath "//*[@id='save']"
    And I see following values in dropdown field
      | VALUE          | DROPDOWN FIELD NAME |
      | N              | VM_NCA              |
      | Y              | VM_NCA              |
      | Africa         | REGION_CODE         |
      | Asia - Pacific | REGION_CODE         |
      | Europe         | REGION_CODE         |
      | Middle East    | REGION_CODE         |
      | North America  | REGION_CODE         |
      | South America  | REGION_CODE         |
      | Unknown        | REGION_CODE         |
    When I enter value: "1234" to text field with Id: "VMEIM_Country_Add__VMEIM_Country_Code_Editable"
    And I enter value: "1234" to text field with Id: "VMEIM_Country_Add__VMEIM_Country_Iso_Code"
    And I enter value: "012345678901234567890123456789012345678901234567890" to text field with Id: "VMEIM_Country_Add__VMEIM_Country_Name"
    And I enter value: "012345678901234567890" to text field with Id: "VMEIM_Country_Add__VMEIM_Country_Continent_Name"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10021 - Used by NCA is mandatory."
    And I should see message: "CFG-10027 - Continent exceeds maximum length of 20."
    And I should see message: "CFG-10027 - ISO Code exceeds maximum length of 3."
    And I should see message: "CFG-10027 - Code exceeds maximum length of 3."
    And I should see message: "CFG-10027 - Name exceeds maximum length of 50."
    When I enter value: "123" to text field with Id: "VMEIM_Country_Add__VMEIM_Country_Code_Editable"
    And I enter value: "123" to text field with Id: "VMEIM_Country_Add__VMEIM_Country_Iso_Code"
    And I enter value: "ABC" to text field with Id: "VMEIM_Country_Add__VMEIM_Country_Continent_Name"
    And I enter value: "ABC" to text field with Id: "VMEIM_Country_Add__VMEIM_Country_Name"
    And I select value: "N" from dropdown list with name: "VM_NCA"
    And I select a random value from the dropdown with id "VMEIM_Country_Add__REGION_CODE"
    And I click button with label: "Submit"
    Then I see link with title: "Code: 123"
    When I click link with title: "Code: 123"
    Then I assert that field with id "VMEIM_Country_Edit__VMEIM_Country_Name" is mandatory
    And I assert that field with id "VMEIM_Country_Edit__REGION_CODE" is mandatory
    And I assert that field with id "VMEIM_Country_Edit__VM_NCA" is mandatory
    And I assert that I can see any element with the following texts
      | Code                 |
      | ISO Code             |
      | Continent            |
      | Narcotic             |
      | OFAC                 |
      | Crook Country        |
      | Suspicious           |
      | External Access      |
      | Tax Haven            |
      | High Risk            |
      | FATF                 |
      | Europe               |
      | Terrorist Haven      |
      | CB Risk Flag         |
      | Human Trafficking    |
      | Wildlife Trafficking |
    And I assert that I can see any button with the following XPath "//*[@id='save']"
    And I see following values in dropdown field
      | VALUE          | DROPDOWN FIELD NAME |
      | N              | VM_NCA              |
      | Y              | VM_NCA              |
      | Africa         | REGION_CODE         |
      | Asia - Pacific | REGION_CODE         |
      | Europe         | REGION_CODE         |
      | Middle East    | REGION_CODE         |
      | North America  | REGION_CODE         |
      | South America  | REGION_CODE         |
      | Unknown        | REGION_CODE         |
      | E              | HIGHRISK_FLAG       |
      | H              | HIGHRISK_FLAG       |
      | L              | HIGHRISK_FLAG       |
      | M              | HIGHRISK_FLAG       |
    When I enter value: "1234" to text field with Id: "VMEIM_Country_Edit__VMEIM_Country_Iso_Code"
    And I enter value: "012345678901234567890123456789012345678901234567890" to text field with Id: "VMEIM_Country_Edit__VMEIM_Country_Name"
    And I enter value: "012345678901234567890" to text field with Id: "VMEIM_Country_Edit__VMEIM_Country_Continent_Name"
    And I select first value from dropdown list with id: "VMEIM_Country_Edit__VM_NCA"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10021 - Used by NCA is mandatory."
    And I should see message: "CFG-10027 - Continent exceeds maximum length of 20."
    And I should see message: "CFG-10027 - ISO Code exceeds maximum length of 3."
    And I should see message: "CFG-10027 - Name exceeds maximum length of 50."
    When I enter value: "124" to text field with Id: "VMEIM_Country_Edit__VMEIM_Country_Iso_Code"
    And I enter value: "ABCD" to text field with Id: "VMEIM_Country_Edit__VMEIM_Country_Name"
    And I enter value: "ABCD" to text field with Id: "VMEIM_Country_Edit__VMEIM_Country_Continent_Name"
    And I select value: "N" from dropdown list with name: "VM_NCA"
    And I select a random value from the dropdown with id "VMEIM_Country_Edit__REGION_CODE"
    And I click button with label: "Submit"
    Then I see link with title: "Code: 123"
    When I hover over element using xpath: "//tr[@id='VMEIM_Country_Listrow0']//span[contains(@class,'cs-icon-info')]" and click element using xpath: "//tr[@id='VMEIM_Country_Listrow0']//a[normalize-space(text())='Delete Country']"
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
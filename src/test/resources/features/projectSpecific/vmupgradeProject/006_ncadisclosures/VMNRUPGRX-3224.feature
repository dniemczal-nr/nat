#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3224 -Dheadless=false

@VMNRUPGRX-3224
@ncadisclosures_regression
@ncadisclosures_regression_set_06
@full_regression

Feature: [VMNRUPGRX-3224] - Disable button Criminal Terrorist Property if Report Type has not been selected

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed and not displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value                     |
      | Created Date From | 01/01/2015                |
      | Disclosure Type   | PoCA                      |
      | Type / Sub Type   | AML - Suspicious Activity |
      | Disclosure Status | Pending Approval          |
      | Org Unit          | Virgin Money UK           |
      | Defence Requested | No                        |
    And I select the first available case to edit on All Disclosures Page
    Then I assert that link "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]" is not present
    When I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click on checkbox with id: "checkbox_DISC_Disc_ReportDetails__DISC_Disc_DefenceRequested"
    And I click button with label: "Validate and Save"
    And I wait here for: "5" seconds
    Then I assert that link "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]" is present
    And I click on element with XPath: "//a[contains(normalize-space(.),'Report Details')]"
    And I select value: "PoCA" from dropdown list with name: "NCA_REPORT_TYPE"
    And I click on checkbox with id: "checkbox_DISC_Disc_ReportDetails__DISC_Disc_DefenceRequested"
    And I click button with label: "Validate and Save"
    And I click button with label: "Confirm"
    Then I assert that link "//a[@class='node' and contains(text(),'Criminal or Terrorist Property') and contains(text(),'VALIDATE')]" is not present
    And I logout

    Examples:
      | user         |
      | test_lpe_mgr |

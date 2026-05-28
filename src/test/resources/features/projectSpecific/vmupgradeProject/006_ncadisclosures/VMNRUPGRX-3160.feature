#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3160 -Dheadless=false

@VMNRUPGRX-3160
@ncadisclosures_regression
@ncadisclosures_regression_set_06
@full_regression

Feature: [VMNRUPGRX-3160] - In All Disclosures search screen, Type/Sub-Type field has Case Type dropdown options for which the user cannot create the disclosure

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click element by id: "DISC_SearchDiscSupplementaryRegion_1"
    And I see only following values in dropdown field at "//select[@name='DOMAIN_ID']"
      | AML - DAML                |
      | AML - Manual SAR          |
      | AML - Suspicious Activity |
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |

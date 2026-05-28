#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2944 -Dheadless=false

@VMNRUPGRX-2944
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-2944] - For Update Sar Id /Enter Moratorium Actions, when date selected manually Time stamp is not getting removed.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    #Status Submitted
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Type   | PoCA            |
      | Disclosure Status | Submitted       |
      | Org Unit          | Virgin Money UK |
    And I select the first available case on All Disclosures Page
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    When I click on element with XPath: "//span[contains(@id, 'Content')]"
    And I click on element with XPath: "//a[contains(text(), 'Update SAR Id')]"
    Then I assert that I can see any element with text "Acknowledge Disclosure"
    And I check field format by xpath: "//input[@name='DAML_DUE_DATE']" with expected format: "Date format"
    When I click button with label: "Cancel"
    # Status DAML Declined
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Type   | PoCA            |
      | Disclosure Status | DAML Declined   |
      | Org Unit          | Virgin Money UK |
    And I select the first available case on All Disclosures Page
    Then I assert that Case status is "DAML Declined" on Case Details Page
    When I click on element with XPath: "//span[contains(@id, 'Content')]"
    And I click on element with XPath: "//a[contains(text(), 'Enter Moratorium Period')]"
    Then I assert that I can see any element with text "Entering Moratorium"
    And I check field format by xpath: "//input[@name='MORATORIUM_DUE_DATE']" with expected format: "Date format"
    When I click button with label: "Cancel"
    # Status Moratorium
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Type   | PoCA            |
      | Disclosure Status | Moratorium      |
      | Org Unit          | Virgin Money UK |
    And I select the first available case on All Disclosures Page
    Then I assert that Case status is "Moratorium" on Case Details Page
    When I click on element with XPath: "//span[contains(@id, 'Content')]"
    And I click on element with XPath: "//a[contains(text(), 'Update Moratorium Response')]"
    Then I assert that I can see any element with text "Update Moratorium Response"
    And I check field format by xpath: "//span[contains(@class,'Moratorium_Date')]//span[contains(@class,'ab-value')]" with expected format: "Date format"
    And I click button with label: "Cancel"
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_risksysmgr |
      | test_lpe_snrinv     |
      | test_live_supr      |
      | test_live_mgr       |

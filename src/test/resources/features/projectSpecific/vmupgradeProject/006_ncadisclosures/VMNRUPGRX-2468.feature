#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2944 -Dheadless=false

@VMNRUPGRX-2468
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression


Feature: [VMNRUPGRX-2468] - For Update Sar Id /Enter Moratorium Actions, when date selected manually Time stamp is not getting removed.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Group Work-->All Disclosures-->unable to search using 'Disclosure ID' only.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Type   | PoCA            |
      | Disclosure Status | Submitted       |
      | Org Unit          | Virgin Money UK |
    And I remember value at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosuresMatching_1row0']/td[2]/span" and store it as "disclosureID1"
    And I remember value at "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosuresMatching_1row1']/td[2]/span" and store it as "disclosureID2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click button with label: "Clear"
    And I put value from "disclosureID1" into field at "//input[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I select the first available case on All Disclosures Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click button with label: "Clear"
    And I put value from "disclosureID2" into field at "//input[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_Search_DISC_KEY_1']"
    And I select the first available case on All Disclosures Page
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_risksysmgr |
      | test_live_supr      |
      | test_live_mgr       |

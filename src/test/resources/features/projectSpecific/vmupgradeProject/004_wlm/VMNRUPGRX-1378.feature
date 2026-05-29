#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1378" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1378
@wlm_regression
@full_regression
@wlm_regression_set_01

Feature: [VMNRUPGRX-1378] - WLM View is defaulting results to Sanctions & PEP

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I click on element with XPath: "/html/body/table/tbody/tr[2]/td/div/div[1]/span"
    And I click element by id: "VMWLM_AlertsSearch_SupplementaryAttr_Static"
    Then I see value: "Sanctions & PEP" in text field: "Type/Sub Type"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    When I click element by id: "VMWLM_AlertsSearch_SupplementaryAttr_Static_1"
    Then I see value: "Sanctions & PEP" in text field: "Type/Sub Type"
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
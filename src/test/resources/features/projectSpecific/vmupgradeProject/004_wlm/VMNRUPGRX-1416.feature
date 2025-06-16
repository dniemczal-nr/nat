#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1416" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1416
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1416] - Country data does not mismatch between Subject detail section and Subject data source fields.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in customer details are displayed correctly
    When I log into NetReveal as "<user>"
    # Step 1
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.customer_source_ref_id FROM customers c INNER JOIN alert_header ah ON c.customer_source_ref_id = ah.customer_source_ref_id WHERE c.country_of_origin != c.country_of_residence AND ah.alert_identifier LIKE 'W%' AND ah.best_match_list_name NOT LIKE '%VM Ad Hoc Lists%' AND ah.best_match_list_name NOT LIKE '%WORLDCHECK%' |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_Subject_ParsedFieldstab"
    Then I assert that element in "//label[.='Country']/following::span[@class='ab-value ab-read-only ab-text-field'][1] | //tr[td[1]/span[.='COUNTRY']]/td[2]/span" is equal to element in "//tr[td[1]/span[.='subject_country']]/td[2]"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.customer_source_ref_id FROM customers c INNER JOIN alert_header ah ON c.customer_source_ref_id = ah.customer_source_ref_id WHERE c.country_of_origin != c.country_of_residence AND ah.alert_identifier LIKE 'W%' AND ah.best_match_list_name LIKE '%VM Ad Hoc Lists%' AND ah.best_match_list_name NOT LIKE '%WORLDCHECK%' |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_Subject_ParsedFieldstab"
    Then I assert that element in "//label[.='Country']/following::span[@class='ab-value ab-read-only ab-text-field'][1] | //tr[td[1]/span[.='COUNTRY']]/td[2]/span" is equal to element in "//tr[td[1]/span[.='subject_country']]/td[2]"
    # Step 2 - Looking for WorldCheck WLM
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT c.customer_source_ref_id FROM customers c INNER JOIN alert_header ah ON c.customer_source_ref_id = ah.customer_source_ref_id WHERE c.country_of_origin != c.country_of_residence AND ah.alert_identifier LIKE 'W%' AND ah.best_match_list_name NOT LIKE '%VM Ad Hoc Lists%' AND ah.best_match_list_name LIKE '%WORLDCHECK%' |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "WLM_Subject_ParsedFieldstab"
    Then I assert that element in "//label[.='Country']/following::span[@class='ab-value ab-read-only ab-text-field'][1] | //tr[td[1]/span[.='COUNTRY']]/td[2]/span" is equal to element in "//tr[td[1]/span[.='subject_country']]/td[2]"
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
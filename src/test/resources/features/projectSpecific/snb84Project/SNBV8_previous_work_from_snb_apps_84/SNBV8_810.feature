#mvn clean verify -Dcucumber.filter.tags=@SNBV8_810 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_810

Feature: SNBV8-810 - WLM S&P Screen Changes - Listing Customers

  Background:
    Given I open NetReveal Environment

  Scenario: Changing field text name - section 12.2.1 Listing Customers
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I click element by id: "EIM_SearchCustomer__EIM_SearchCustomerIDPartition"
    Then I see value: "Customer CIF" in field: "pairLeft captionspan_EIM_SearchCustomerSourceRefId"
    And I see value: "Client ID" in field: "pairLeft captionspan_EIM_CustomerTaxNumbe"
    And I see value: "Branch Code" in field: "pairLeft captionspan_EIM_SearchSortCode_4"
    And I do not see field: "Customer ID"
    And I do not see field: "Tax Number"
    And I do not see field: "Sort Code"
    And I see value: "CIF" in field: "DataTables_sort_wrapper"
    And I see value: "Client ID" in field: "DataTables_sort_wrapper"
    And I do not see field: "ID"
    And I do not see field: "Tax Number"
#mvn clean verify -Dcucumber.filter.tags="@PRO_219_Customized_View_Created_With_New_Additional_Fields" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_219_Customized_View_Created_With_New_Additional_Fields
@BHFSGEP-6263
@screenshot

Feature: Project Specific - 219 - Customized view created with new additional fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Customized view created with new additional fields
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I click element by id: "Search"
    Then I see value: "Customer Type" in field: "DataTables_sort_wrapper"
    And I see value: "Country of Residence" in field: "DataTables_sort_wrapper"
    And I see value: "Nationality" in field: "DataTables_sort_wrapper"
    And I see value: "Country/Place of Birth" in field: "DataTables_sort_wrapper"
    And I see value: "BHFS Legal Entity" in field: "DataTables_sort_wrapper"
    And I see value: "PEP" in field: "DataTables_sort_wrapper"
    When I click element by id: "ToolTables_EIMBHFS_ListCustomersMatching_interactiveListTable_1"
    And I click element by id: "ToolTables_EIMBHFS_ListCustomersMatching_interactiveListTable_3"
    Then I do not see value: "Customer Type" in field: "DataTables_sort_wrapper"
    And I do not see value: "Country of Residence" in field: "DataTables_sort_wrapper"
    And I do not see value: "Nationality" in field: "DataTables_sort_wrapper"
    And I do not see value: "Country/Place of Birth" in field: "DataTables_sort_wrapper"
    And I do not see value: "BHFS Legal Entity" in field: "DataTables_sort_wrapper"
    And I do not see value: "PEP" in field: "DataTables_sort_wrapper"
    When I click element by id: "ToolTables_EIMBHFS_ListCustomersMatching_interactiveListTable_1"
    And I click element by text: "Reset to Default View"
    Then I see value: "Customer Type" in field: "DataTables_sort_wrapper"
    And I see value: "Country of Residence" in field: "DataTables_sort_wrapper"
    And I see value: "Nationality" in field: "DataTables_sort_wrapper"
    And I see value: "Country/Place of Birth" in field: "DataTables_sort_wrapper"
    And I see value: "BHFS Legal Entity" in field: "DataTables_sort_wrapper"
    And I see value: "PEP" in field: "DataTables_sort_wrapper"

    Examples:
      | user  | id |
      | admin | C% |

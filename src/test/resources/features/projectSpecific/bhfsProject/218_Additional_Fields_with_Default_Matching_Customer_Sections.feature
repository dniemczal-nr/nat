#mvn clean verify -Dcucumber.filter.tags="@PRO_218_Additional_Fields_with_Default_Matching_Customer_Sections" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_218_Additional_Fields_with_Default_Matching_Customer_Sections
@BHFSGEP-6261
@screenshot

Feature: Project Specific - 218 - "additional fields" with default in matching customer section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "additional fields" with default in matching customer section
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

    Examples:
      | user  | id |
      | admin | C% |

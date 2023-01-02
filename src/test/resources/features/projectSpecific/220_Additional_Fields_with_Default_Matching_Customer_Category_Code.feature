#mvn clean verify -Dcucumber.filter.tags="@PRO_220_Additional_Fields_with_Default_Matching_Customer_Category_Code" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_220_Additional_Fields_with_Default_Matching_Customer_Category_Code
@BHFSGEP-6264
@screenshot

Feature: Project Specific - 220 - Additional fields display customers(which have customer_category_code = RESPONDENT)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Additional fields display customers(which have customer_category_code = RESPONDENT)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I click element by id: "ToolTables_EIMBHFS_ListCustomersMatching_interactiveListTable_1"
    And I click element by id: "ToolTables_EIMBHFS_ListCustomersMatching_interactiveListTable_5"
    And I enter value: "<id>" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I click element by id: "EIMBHFS_OtherCustAttributesPartition"
    And I select value: "Respondent" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    Then I see value: "Customer Type" in field: "DataTables_sort_wrapper"
    And I see value: "Country of Residence" in field: "DataTables_sort_wrapper"
    And I see value: "Nationality" in field: "DataTables_sort_wrapper"
    And I see value: "Country/Place of Birth" in field: "DataTables_sort_wrapper"
    And I see value: "BHFS Legal Entity" in field: "DataTables_sort_wrapper"
    And I see value: "PEP" in field: "DataTables_sort_wrapper"
    And I see text: "Respondent" in: " CUSTOMER_CATEGORY"

    Examples:
      | user  | id                  |
      | admin | CUS_1077_B_629_002C |
      | admin | C%                  |

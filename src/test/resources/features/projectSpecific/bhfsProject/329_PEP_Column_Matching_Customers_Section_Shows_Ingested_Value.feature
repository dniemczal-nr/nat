#mvn clean verify -Dcucumber.filter.tags="@329_PEP_Column_Matching_Customers_Section_Shows_Ingested_Value" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@329_PEP_Column_Matching_Customers_Section_Shows_Ingested_Value
@BHFS-4228
@screenshot

Feature: Project Specific - 329 - Verifying PEP Column Matching Customers Section

  Background:
    Given I open NetReveal Environment

@BHFS-4260
Scenario Outline: Check if PEP Column is visible and can be changed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I select value: "<customerType>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "<customerCategory>" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link in section "pairRight fieldspan_EIMBHFS_CustomerIs"
    And I select option: "Yes" from dropdown list with id: "EIM_CustomerPEPUpdate__CUSTOMER_PEP_FLAG"
    And I click element by id: "EIM_CustomerPEPUpdateEIM_CustomerPersonalPEPSave10"
    Then I see text: "Yes" in section: "pairRight fieldspan_EIMBHFS_CustomerIsPEP_CP  platformRedBackground"
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I search remembered Customer Name on Customers Page
    And I click element by id: "Search"
    Then I see text: "Yes" in: "PEP_FLAG_INGESTED"

    Examples:
      | user  | customerType | customerCategory |
      | admin | Corporate    | Prospect         |
      | admin | Corporate    | Retail           |
      | admin | Corporate    | Connected Party  |
      | admin | Corporate    | KYB_Review       |
      | admin | Personal     | Prospect         |
      | admin | Personal     | Retail           |
      | admin | Personal     | Connected Party  |
      | admin | Personal     | IDV-Review       |
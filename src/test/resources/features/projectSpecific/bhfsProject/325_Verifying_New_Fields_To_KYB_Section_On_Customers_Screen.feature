#mvn clean verify -Dcucumber.filter.tags="@325_Verifying_New_Fields_To_KYB_Section_On_Customers_Screen.feature"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@325_Verifying_New_Fields_To_KYB_Section_On_Customers_Screen.feature
@BHFS-3708
@screenshot

Feature: Project Specific - 323 - Check for KYB Customers Screen Details and Access

  Background:
    Given I open NetReveal Environment

@BHFS-4003
Scenario Outline: Check if KYC Alert Screen are accessible and is properly propagated
  When I log into NetReveal as "<user>"
  And I am on Main Menu
  And I open menu item: "Back Office->Subjects->Customers"
  And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
  And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
  And I select value: "KYB_Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
  And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
  And I click element by id: "Search"
  And I get first available Customer ID on Customer Details Page
  And I select the first available Customer on Customers Page
  And I click first link in field id: "CDDBHFS__CorporateCustomer_KYBtab"
  And I click on link in section "pairRight fieldspan_CDDBHFS_Corp_Cust_KYB_KYP_Admin_URL"
  And I click first link in field id: "EIM_SubjectDetAlertsHeadAlertstab"
  And I select the first available alert on Customer Page
  And I save selected values of alert details on Alert Details Page
  Then I assert that selected values of customer details are present on DB

  Examples:
      | user  |
      | admin |

@BHFS-4004
  Scenario Outline: Check if KYC Alerts Screens are accessible
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "Connected Party" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    Then I see text: "Connected Party" in section: ""
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "IDV-Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    Then I see text: "IDV-Review" in section: ""
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "Prospect" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    Then I see text: "Prospect" in section: ""
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I select value: "Corporate" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "Retail" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    Then I see text: "Retail" in section: ""

    Examples:
      | user  |
      | admin |

@BHFS-4005
  Scenario Outline: Check if KYC Alerts Tab not appear on other alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on Customers Page
    And I select value: "Personal" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I enter value: "%C%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I click element by id: "Search"
    And I select the first available Customer on Customers Page
    Then I do not see link with text: "KYB"

    Examples:
      | user  |
      | admin |


#mvn clean verify -Dcucumber.filter.tags=@SNBV8_521 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_521

Feature: SNBV8-521 - WLM S&P Screen Changes - Verifying Subject Details Section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Corp Alert for the Customer
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<Name>" to text field: "CUSTOMER_NAME"
    And I click element by id: "EIM_OtherCustAttributesPartition"
    And I select value: "<Customer>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab in Alerts tab on Customer Details Page
    And I hove over element with title: "Create an Alert on this customer"
    And I click element by id: "EIM_CustomerAlerts_AllAlertsCDD_CreateNewAlertLinkCustomerEIM_CreateNewAlertLinkCustomer30"
    And I logout

    Examples:
      | Customer  | Name                   |
      | Corporate | Custcpqa Validlinktype |
      | Personal  | Sanctqa Persalert      |

  Scenario Outline: Check if we can see proper field text name (Section 19.7.9 Subject Details Section)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<Name>" to text field: "CUSTOMER_NAME"
    And I click element by id: "EIM_OtherCustAttributesPartition"
    And I select value: "<Customer>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I click button with label: "Search"
    And I click element by id: "popup_EIM_ListCustomersMatchingrow0__EIM_CustomerActiveAlerts__EIM_Customers_ActiveAlertsonCustomers"
    And I click button with label: "Customer Alerts Screen"
    And I select the first available alert on Customer Page
    Then I see value: "Subject CIF" in field: "pairLeft captionspan_EIM_AlertSubjectDetailsSubjectID"
    And I see value: "Client ID" in field: "pairLeft captionspan_EIM_AlertSubjectDetailsTaxNumber"
    And I do not see field: "Subject ID"
    And I do not see field: "Tax Number"
    When I click element by id: "popup_null__EIM_AlertSubjectDetailsTaxNumber__EIM_CustomerTaxNumbersRO"
    Then I see value: "Client ID" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_TaxNumber"
    And I see value: "Client ID Type" in field: "pairLeft captionspan_EIM_CTR_TAX_NUMBER_TYPE"
    And I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_RegistrationNumber"
    And I do not see field: "Tax Number"
    And I do not see field: "Tax Number Type"
    And I do not see field: "Registration Number"

    Examples:
      | Customer  | Name                   |
      | Corporate | Custcpqa Validlinktype |
      | Personal  | Sanctqa Persalert      |
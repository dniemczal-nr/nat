#mvn clean verify -Dcucumber.filter.tags="@PRO_173_Customer_Details_Properties"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_173_Customer_Details_Properties
@BHFSGEP-5357
@screenshot

Feature: Project Specific - 173 - Customer Details: Properties

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Customer Details: Properties
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Properties"
    And I see link with text: "Property ID"
    And I see link with text: "Property Name"
    When I click element with label: "<property id>"
    Then I see link with text: "Account Holders"
    And I see link with text: "Customer ID"
    And I see link with text: "Account Holder Name"
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I do not see link with text: "Properties"
    And I do not see link with text: "Property ID"
    And I do not see link with text: "Property Name"

    Examples:
      | user  | id                    | property id           |
      | admin | ACN-CUST-TM_V01-00001 | BHFSGEP-2600_RT_7_HM2 |

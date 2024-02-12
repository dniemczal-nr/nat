#mvn clean verify -Dcucumber.filter.tags="@PRO_174_CDDworkflow_CustomerDetails_AccountHolders"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_174_CDDworkflow_CustomerDetails_AccountHolders
@BHFSGEP-5358
@screenshot

Feature: Project Specific - 174 - QC CDD workflow - Customer Details: Account Holders

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC CDD workflow - Customer Details: Account Holders
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Account Holders"
    And I see link with text: "Customer ID"
    And I see link with text: "Account Holder Name"
    When I click element with label: "<property id>"
    Then I see link with text: "Properties"
    And I see link with text: "Property ID"
    And I see link with text: "Property Name"
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I do not see link with text: "Account Holders"

    Examples:
      | user  | id                 | property id        |
      | admin | ACC_ID_RT_0001_CP1 | ACC_ID_RT_0001_CP3 |

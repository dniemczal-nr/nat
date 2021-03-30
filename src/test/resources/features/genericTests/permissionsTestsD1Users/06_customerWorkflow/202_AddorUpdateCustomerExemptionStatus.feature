#mvn clean verify -Dtags="@GEN_202_AddOrUpdateCustomerExemptionStatus_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_202_AddOrUpdateCustomerExemptionStatus
@NetRevealGenericPermissionsCustomer_D1
@NetRevealGenericPermissionsOther_D1
@GEN_202_AddOrUpdateCustomerExemptionStatus_D1
@ignore

Feature: Permissions - 202 - Customer - Add or Update Customer Exemption Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add or update customer exemption status
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Exemptions" tab on Customer Details Page
    And I fill required fields and save to update Customer Exemption status on Customer Details Page
    Then I assert that Customer Exemption status contains text entered during adding or updating on Customer Details Page

    Examples:
      | user            |
      | ISP AML Officer |
      | ISP Governance2 |
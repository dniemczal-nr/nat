#mvn clean verify -Dcucumber.filter.tags="@GEN_202_AddOrUpdateCustomerExemptionStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_202_AddOrUpdateCustomerExemptionStatus

Feature: Permissions - 202 - Customer - Add or Update Customer Exemption Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add or update customer exemption status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Exemptions" tab on Customer Details Page
    And I fill required fields and save to update Customer Exemption status on Customer Details Page
    Then I assert that Customer Exemption status contains text entered during adding or updating on Customer Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |
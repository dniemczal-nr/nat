#mvn clean verify -Dcucumber.filter.tags="@GEN_195_ChangeRelationshipTypeOfCustomerToCustomer_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_195_ChangeRelationshipTypeOfCustomerToCustomer
@NetRevealGenericPermissionsCustomer_D1
@NetRevealGenericPermissionsOther_D1
@GEN_195_ChangeRelationshipTypeOfCustomerToCustomer_D1

Feature: Permissions - 195 - Customer - Change Relationship Type of Customer to Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship type of customer to customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Customers" tab in Subject tab on Customer Details Page
    And I link another "Personal" Customer if there is no customer linked on Customer Details Page
    And I change first relationship type in Subject Customers tab on Customer Details Page
    Then I assert that first relationship type of customer to customer is changed on Customer Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |
#mvn clean verify -Dcucumber.filter.tags="@GEN_198_LinkToAnotherCustomer_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_198_LinkToAnotherCustomer
@NetRevealGenericPermissionsCustomer_D1
@NetRevealGenericPermissionsOther_D1
@GEN_198_LinkToAnotherCustomer_D1

Feature: Permissions - 198 - Customer - Link To Another Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link to another customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I link another "Personal" Customer on Customer Details Page
    Then I assert that selected Customer is linked to Customer on Customer Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |
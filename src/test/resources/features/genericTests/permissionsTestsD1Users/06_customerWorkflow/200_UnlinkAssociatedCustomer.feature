#mvn clean verify -Dcucumber.filter.tags="@GEN_200_UnlinkAssociatedCustomer_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_200_UnlinkAssociatedCustomer
@NetRevealGenericPermissionsCustomer_D1
@NetRevealGenericPermissionsOther_D1
@GEN_200_UnlinkAssociatedCustomer_D1

Feature: Permissions - 200 - Customer - Unlink Associated Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink associated customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I link another "Corporate" Customer on Customer Details Page
    And I search remembered Customer ID using subsearcher on Customer Details Page
    And I wait for end of the processing
    And I count how many "Customer" records are displaying on Customer Details Page
    And I unlink first available record on Customer Details Page
    And I wait for end of the processing
    Then I assert that one "Customer" record is removed on Customer Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |
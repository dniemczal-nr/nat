#mvn clean verify -Dcucumber.filter.tags="@GEN_189_UpdateAssociatedInformation_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_189_UpdateAssociatedInformation
@NetRevealGenericPermissionsCustomer_D1
@NetRevealGenericPermissionsOther_D1
@GEN_189_UpdateAssociatedInformation_D1

Feature: Permissions - 189 - Customer - Update Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update Associated Information to Customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I access Associated Information tab on Customer Details Page
    And I navigate to Arrest Details editing section on Customer Details Page
    And I update Associated Information about Arrest Details on Customer Details Page
    Then I assert that correct Associated Information about Arrest Details is present on Customer Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |
#mvn clean verify -Dcucumber.filter.tags="@GEN_201_RemoveCustomerAssociatedPartyLink_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_201_RemoveCustomerAssociatedPartyLink
@NetRevealGenericPermissionsCustomer_D1
@NetRevealGenericPermissionsOther_D1
@GEN_201_RemoveCustomerAssociatedPartyLink_D1

Feature: Permissions - 201 - Customer - Remove Customer Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove customer associated party link
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Associated Parties" tab in Subject tab on Customer Details Page
    And I link Associated Party to Customer on Customer Details Page
    And I search remembered Associated Party Name using subsearcher on Customer Details Page
    And I wait for end of the processing
    And I count how many "Associated Party" records are displaying on Customer Details Page
    And I unlink first available record on Customer Details Page
    And I wait for end of the processing
    Then I assert that one "Associated Party" record is removed on Customer Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |
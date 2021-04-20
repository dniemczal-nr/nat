#mvn clean verify -Dcucumber.filter.tags="@GEN_196_ChangeRelationshipTypeOfCustomerToAssociatedParty_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_196_ChangeRelationshipTypeOfCustomerToAssociatedParty
@NetRevealGenericPermissionsCustomer_D1
@NetRevealGenericPermissionsOther_D1
@GEN_196_ChangeRelationshipTypeOfCustomerToAssociatedParty_D1

Feature: Permissions - 196 - Customer - Change Relationship Type of Customer to Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship type of customer to associated party
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Associated Parties" tab in Subject tab on Customer Details Page
    And I link Associated Party if there is no Associated Party linked on Customer Details Page
    And I clean filters in subsearcher
    And I wait for end of the processing
    And I change first relationship type in Subject Associated Parties tab on Customer Details Page
    Then I assert that first relationship type of customer to associated party is changed on Customer Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |
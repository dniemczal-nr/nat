#mvn clean verify -Dcucumber.filter.tags="@GEN_196_ChangeRelationshipTypeOfCustomerToAssociatedParty_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_196_ChangeRelationshipTypeOfCustomerToAssociatedParty
@NetRevealGenericPermissionsCustomer_D2
@NetRevealGenericPermissionsOther_D2
@GEN_196_ChangeRelationshipTypeOfCustomerToAssociatedParty_D2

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
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
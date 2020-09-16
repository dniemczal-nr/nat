#mvn clean verify -Dtags="@GEN_201_RemoveCustomerAssociatedPartyLink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_201_RemoveCustomerAssociatedPartyLink
@ignore

Feature: Permissions - 201 - Customer - Remove Customer Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove customer associated party link
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Associated Parties" tab in Subject tab on Customer Details Page
    And I link Associated Party if there is no Associated Party linked on Customer Details Page
    And I get first available Associated Party Name on Customer Details Page
    And I unlink first available record on Customer Details Page
    Then I assert that selected Associated Party is unlinked on Customer Details Page
    And I log out using browser

    Examples:
      | user                      |
	  | L1_Analyst                |
	  | L1_Analyst_external_CC    |
	  | L1_Supervisor             |
	  | L1_Supervisor_external_CC |
	  | L2_Supervisor             |
	  | L2_Analyst                |
	  | Competence_Center_Manager |
#mvn clean verify -Dtags="@GEN_200_UnlinkAssociatedCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_200_UnlinkAssociatedCustomer
@ignore

Feature: Permissions - 200 - Customer - Unlink Associated Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink associated customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Customers" tab in Subject tab on Customer Details Page
    And I link another "Personal" Customer if there is no customer linked on Customer Details Page
    And I get first available Customer ID on Customer Details Page
    And I unlink first available record on Customer Details Page
    Then I assert that selected Customer is unlinked on Customer Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |